#!/usr/bin/env python3
"""
check_symbols.py - report symbols the stock blobs need that the built system does not provide.

Run after "m systemimage": python3 check_symbols.py out/target/product/<device>/system
For every ELF in system/vendor/lib{,64} it lists the undefined dynamic symbols that no library of
the same bitness defines (system/lib*, system/vendor/lib*). Those are the shims still missing.
"""
import subprocess, sys, collections
from pathlib import Path

def dynsyms(path):
    p = subprocess.run(['readelf', '--dyn-syms', '-W', str(path)], capture_output=True, text=True)
    und, dfn = set(), set()
    for line in p.stdout.splitlines():
        f = line.split()
        if len(f) < 8 or not f[0].rstrip(':').isdigit():
            continue
        name, ndx, bind = f[7].split('@')[0], f[6], f[4]
        if ndx == 'UND':
            if bind != 'WEAK' and name:
                und.add(name)
        else:
            dfn.add(name)
    return und, dfn

def main():
    root = Path(sys.argv[1])
    report = []
    for lib in ('lib', 'lib64'):
        dirs = [root / lib, root / 'vendor' / lib, root / lib / 'hw', root / 'vendor' / lib / 'hw', root / 'vendor' / lib / 'egl']
        files = []
        for d in dirs:
            if d.is_dir():
                files += [f for f in d.iterdir() if f.is_file() and f.suffix == '.so']
        defined, undefined = set(), {}
        for f in files:
            u, d = dynsyms(f)
            defined |= d
            undefined[f] = u
        for f, u in sorted(undefined.items()):
            if 'vendor' not in f.parts:
                continue                      # only the blobs
            missing = sorted(s for s in u if s not in defined)
            if missing:
                report.append((str(f.relative_to(root)), missing))
    allsyms = sorted({s for _, m in report for s in m})
    dem = {}
    if allsyms:
        out = subprocess.run(['c++filt'], input='\n'.join(allsyms), capture_output=True, text=True).stdout.splitlines()
        dem = dict(zip(allsyms, out))
    print(f'{len(report)} blobs with unresolved symbols, {len(allsyms)} distinct symbols')
    by = collections.Counter(s for _, m in report for s in m)
    print('\n== most common missing symbols (demangled)')
    for s, n in by.most_common(60):
        print(f'{n:>3}  {dem.get(s, s)[:160]}')
    print('\n== per blob')
    for f, m in report:
        print(f'{f}: {len(m)} missing')
        for s in m[:8]:
            print('    ', dem.get(s, s)[:150])

if __name__ == '__main__':
    main()
