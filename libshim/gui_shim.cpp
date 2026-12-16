// Compatibility shim: Android 7.0 (MediaTek) blobs on an Android 8.1 libgui/libui.
// Every symbol below was taken from the undefined symbols of the stock blobs
// (libgui_ext, libui_ext, hwcomposer.mt6735, ...). Untested, see README.
#include <gui/BufferQueue.h>
#include <ui/GraphicBuffer.h>
#include <new>

using namespace android;

extern "C" {

// BufferQueue::createBufferQueue(sp<IGraphicBufferProducer>*, sp<IGraphicBufferConsumer>*,
//                                sp<IGraphicBufferAlloc> const&)   [removed in Android 8.0]
void _ZN7android11BufferQueue17createBufferQueueEPNS_2spINS_22IGraphicBufferProducerEEEPNS1_INS_22IGraphicBufferConsumerEEERKNS1_INS_19IGraphicBufferAllocEEE(
        sp<IGraphicBufferProducer>* outProducer, sp<IGraphicBufferConsumer>* outConsumer,
        void* /* IGraphicBufferAlloc */) {
    BufferQueue::createBufferQueue(outProducer, outConsumer, false);
}

// GraphicBuffer::GraphicBuffer(uint32_t w, uint32_t h, int format, uint32_t usage)
void _ZN7android13GraphicBufferC1Ejjij(GraphicBuffer* self, uint32_t w, uint32_t h,
                                      int format, uint32_t usage) {
    new (self) GraphicBuffer(w, h, (PixelFormat)format, 1u, (uint64_t)usage, "<Unknown>");
}
void _ZN7android13GraphicBufferC2Ejjij(GraphicBuffer* self, uint32_t w, uint32_t h,
                                      int format, uint32_t usage) {
    new (self) GraphicBuffer(w, h, (PixelFormat)format, 1u, (uint64_t)usage, "<Unknown>");
}

// GraphicBuffer::GraphicBuffer(w, h, format, usage, stride, native_handle*, bool keepOwnership)
// The old handle constructor is gone in Android 9, the HandleWrapMethod one exists in 8.x and 9.
void _ZN7android13GraphicBufferC1EjjijjP13native_handleb(GraphicBuffer* self, uint32_t w,
        uint32_t h, int format, uint32_t usage, uint32_t stride, native_handle* handle,
        bool keepOwnership) {
    new (self) GraphicBuffer(handle,
            keepOwnership ? GraphicBuffer::TAKE_HANDLE : GraphicBuffer::WRAP_HANDLE,
            w, h, (PixelFormat)format, 1u, (uint64_t)usage, stride);
}
void _ZN7android13GraphicBufferC2EjjijjP13native_handleb(GraphicBuffer* self, uint32_t w,
        uint32_t h, int format, uint32_t usage, uint32_t stride, native_handle* handle,
        bool keepOwnership) {
    new (self) GraphicBuffer(handle,
            keepOwnership ? GraphicBuffer::TAKE_HANDLE : GraphicBuffer::WRAP_HANDLE,
            w, h, (PixelFormat)format, 1u, (uint64_t)usage, stride);
}

}  // extern "C"
