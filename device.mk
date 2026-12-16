DEVICE_PATH := device/alps/aeon6735_66_d_n

# Screen: 800x1280 portrait panel, mounted upside down (stock uses ro.sf.hwrotation=180)
TARGET_SCREEN_WIDTH := 800
TARGET_SCREEN_HEIGHT := 1280

# Stock (MediaTek) init scripts, fstab and ueventd, ported to 8.1 (seclabel lines removed)
PRODUCT_COPY_FILES += \
    $(foreach f,$(wildcard $(DEVICE_PATH)/rootdir/*.rc),$(f):root/$(notdir $(f))) \
    $(DEVICE_PATH)/rootdir/fstab.mt6735:root/fstab.mt6735 \
    $(DEVICE_PATH)/rootdir/enableswap.sh:root/enableswap.sh

# Hardware features. Only chips that registered on the i2c bus / input subsystem in the TWRP logs.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/tablet_core_hardware.xml:system/etc/permissions/tablet_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:system/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:system/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:system/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.camera.autofocus.xml:system/etc/permissions/android.hardware.camera.autofocus.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:system/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml

# Graphics: the Mali driver is a single libGLES_mali.so
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.egl=mali \
    ro.sf.lcd_density=210 \
    ro.sf.hwrotation=180 \
    ro.opengles.version=196609 \
    debug.hwui.render_dirty_regions=false

# Bring-up only: easy adb. Remove for a release build.
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.adb.secure=0 \
    persist.sys.usb.config=mtp,adb

# The stock firmware is Android 7.0: not a Treble device, no vendor partition
PRODUCT_SHIPPING_API_LEVEL := 24

# HIDL HAL stack that Android 8+ needs even on a non-Treble device. The *-impl packages wrap the
# legacy MediaTek HALs found in system/vendor/lib*/hw (gralloc, hwcomposer, audio.primary, ...).
PRODUCT_PACKAGES += \
    android.hardware.configstore@1.1-service \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.composer@2.1-service \
    android.hardware.memtrack@1.0-impl \
    android.hardware.memtrack@1.0-service \
    android.hardware.light@2.0-impl \
    android.hardware.light@2.0-service \
    android.hardware.power@1.0-impl \
    android.hardware.power@1.0-service \
    android.hardware.sensors@1.0-impl \
    android.hardware.sensors@1.0-service \
    android.hardware.keymaster@3.0-impl \
    android.hardware.keymaster@3.0-service \
    android.hardware.health@2.0-service \
    android.hardware.audio@2.0-service \
    android.hardware.audio@4.0-impl \
    android.hardware.audio.effect@4.0-impl \
    android.hardware.drm@1.0-impl \
    android.hardware.drm@1.0-service \
    android.hardware.media.omx@1.0-service \
    android.hardware.renderscript@1.0-impl \
    android.hardware.wifi@1.0-service \
    audio.a2dp.default \
    audio.r_submix.default \
    audio.usb.default \
    keystore.default \
    wificond \
    libwpa_client \
    wpa_supplicant \
    hostapd

PRODUCT_PACKAGES += \
    libshim_gui \
    webview
