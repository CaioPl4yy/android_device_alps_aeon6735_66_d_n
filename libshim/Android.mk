LOCAL_PATH := $(call my-dir)

# Shim for the MediaTek GUI/UI extension blobs: they call libgui/libui entry points
# that Android 8.x removed or changed (BufferQueue + GraphicBuffer constructors).
include $(CLEAR_VARS)
LOCAL_SRC_FILES := gui_shim.cpp
LOCAL_SHARED_LIBRARIES := libgui libui libutils liblog
LOCAL_MODULE := libshim_gui
LOCAL_MODULE_TAGS := optional
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MULTILIB := both
include $(BUILD_SHARED_LIBRARY)
