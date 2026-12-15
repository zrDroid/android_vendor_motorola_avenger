# Packaged stock executables, APKs and vendor overlays.

ifeq ($(TARGET_DEVICE),marvel)
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := marvel_vendor_motobox
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/bin
LOCAL_MODULE_STEM := motobox
LOCAL_SRC_FILES := proprietary/vendor/bin/motobox
LOCAL_SHARED_LIBRARIES := libc++ libexpat liblog
LOCAL_MODULE_SYMLINKS := \
    bootloaderlog \
    expat \
    fdrcontrol \
    fotacontrol \
    getconfig \
    masterclear \
    poweroffcontrol \
    ptf \
    setconfig \
    test \
    ufsgetsn
include $(BUILD_PREBUILT)

# Stock APKs and RROs: retain exact bytes, signing and vendor paths.
define marvel-reteu-presigned-apk
include $(CLEAR_VARS)
LOCAL_MODULE := $(if $(filter app,$(2)),$(basename $(notdir $(1))),marvel_reteu_apk_$(basename $(notdir $(1))))
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_TAGS := optional
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/$(2)
LOCAL_IS_RUNTIME_RESOURCE_OVERLAY := $(if $(filter overlay,$(2)),true)
LOCAL_INSTALLED_MODULE_STEM := $(notdir $(1))
LOCAL_SRC_FILES := $(1)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_DEX_PREOPT := false
LOCAL_REPLACE_PREBUILT_APK_INSTALLED := $$(LOCAL_PATH)/$$(LOCAL_SRC_FILES)
include $(BUILD_PREBUILT)
endef

$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/CACertService/CACertService.apk,app))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/CneApp/CneApp.apk,app))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/IWlanService/IWlanService.apk,app))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/TimeService/TimeService.apk,app))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/TxPwrAdmin/TxPwrAdmin.apk,app))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/MotoFrameworkResOverlayHWDualSim.apk,overlay))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/MotoFrameworkResOverlayVendorCommon.apk,overlay))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/MotoFrameworkResOverlayWFD.apk,overlay))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/SecureElementResTarget_Vendor.apk,overlay))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/SystemUI__auto_generated_rro_vendor.apk,overlay))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/WifiRes6GhzEnable.apk,overlay))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/WifiResSoftap80211axEnable.apk,overlay))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/framework-res__auto_generated_rro_vendor.apk,overlay))

endif # TARGET_DEVICE == marvel
