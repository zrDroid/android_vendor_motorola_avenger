# Generated prebuilt symlink modules for the stock vendor payload.
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := marvel_vendor_motobox
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/bin
LOCAL_MODULE_STEM := motobox
LOCAL_SRC_FILES := proprietary/vendor/bin/motobox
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

include $(CLEAR_VARS)
LOCAL_MODULE := marvel_vendor_toolbox
LOCAL_OVERRIDES_MODULES := toolbox_vendor
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/bin
LOCAL_MODULE_STEM := toolbox
LOCAL_SRC_FILES := proprietary/vendor/bin/toolbox
LOCAL_MODULE_SYMLINKS := \
    getevent \
    getfattr \
    getprop \
    modprobe \
    sendevent2 \
    setfattr \
    setprop \
    start \
    stop
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := marvel_vendor_toybox_vendor
LOCAL_OVERRIDES_MODULES := toybox_vendor
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/bin
LOCAL_MODULE_STEM := toybox_vendor
LOCAL_SRC_FILES := proprietary/vendor/bin/toybox_vendor
LOCAL_MODULE_SYMLINKS := \
    [ \
    acpi \
    base64 \
    basename \
    blockdev \
    brctl \
    cal \
    cat \
    chattr \
    chcon \
    chgrp \
    chmod \
    chown \
    chroot \
    chrt \
    cksum \
    clear \
    cmp \
    comm \
    cp \
    cpio \
    cut \
    date \
    dd \
    devmem \
    df \
    diff \
    dirname \
    dmesg \
    dos2unix \
    du \
    echo \
    egrep \
    env \
    expand \
    expr \
    fallocate \
    false \
    fgrep \
    file \
    find \
    flock \
    fmt \
    free \
    fsync \
    getconf \
    getenforce \
    grep \
    groups \
    gunzip \
    gzip \
    head \
    hostname \
    hwclock \
    i2cdetect \
    i2cdump \
    i2cget \
    i2cset \
    iconv \
    id \
    ifconfig \
    inotifyd \
    insmod \
    install \
    ionice \
    iorenice \
    kill \
    killall \
    ln \
    load_policy \
    log \
    logger \
    logname \
    losetup \
    ls \
    lsattr \
    lsmod \
    lsof \
    lspci \
    lsusb \
    md5sum \
    microcom \
    mkdir \
    mkfifo \
    mknod \
    mkswap \
    mktemp \
    modinfo \
    more \
    mount \
    mountpoint \
    mv \
    nc \
    netcat \
    netstat \
    nice \
    nl \
    nohup \
    nproc \
    nsenter \
    od \
    paste \
    patch \
    pgrep \
    pidof \
    pkill \
    pmap \
    printenv \
    printf \
    ps \
    pwd \
    readelf \
    readlink \
    realpath \
    renice \
    restorecon \
    rm \
    rmdir \
    rmmod \
    rtcwake \
    runcon \
    sed \
    sendevent \
    seq \
    setenforce \
    setsid \
    sha1sum \
    sha224sum \
    sha256sum \
    sha384sum \
    sha512sum \
    sleep \
    sort \
    split \
    stat \
    strings \
    stty \
    swapoff \
    swapon \
    sync \
    sysctl \
    tac \
    tail \
    tar \
    taskset \
    tee \
    time \
    timeout \
    top \
    touch \
    tr \
    true \
    truncate \
    tty \
    uclampset \
    ulimit \
    umount \
    uname \
    uniq \
    unix2dos \
    unlink \
    unshare \
    uptime \
    usleep \
    uudecode \
    uuencode \
    uuidgen \
    vi \
    vmstat \
    watch \
    wc \
    which \
    whoami \
    xargs \
    xxd \
    yes \
    zcat
include $(BUILD_PREBUILT)


# Stock APKs and RROs: retain exact bytes, signing and vendor paths.
define marvel-reteu-presigned-apk
include $(CLEAR_VARS)
LOCAL_MODULE := marvel_reteu_apk_$(basename $(notdir $(1)))
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_TAGS := optional
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/$(patsubst proprietary/vendor/%/,%,$(dir $(1)))
LOCAL_INSTALLED_MODULE_STEM := $(notdir $(1))
LOCAL_SRC_FILES := $(1)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_DEX_PREOPT := false
LOCAL_REPLACE_PREBUILT_APK_INSTALLED := $$(LOCAL_PATH)/$$(LOCAL_SRC_FILES)
include $(BUILD_PREBUILT)
endef

$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/CACertService/CACertService.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/CneApp/CneApp.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/IWlanService/IWlanService.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/TimeService/TimeService.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/app/TxPwrAdmin/TxPwrAdmin.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/MotoFrameworkResOverlayHWDualSim.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/MotoFrameworkResOverlayVendorCommon.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/MotoFrameworkResOverlayWFD.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/SecureElementResTarget_Vendor.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/SystemUI__auto_generated_rro_vendor.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/WifiRes6GhzEnable.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/WifiResSoftap80211axEnable.apk))
$(eval $(call marvel-reteu-presigned-apk,proprietary/vendor/overlay/framework-res__auto_generated_rro_vendor.apk))

# The base vendor product independently selects these names. Keep the RETEU
# binary ABI for its HALs; these modules replace installation ownership only.
define marvel-reteu-vendor-lib
include $(CLEAR_VARS)
LOCAL_MODULE := marvel_reteu_$(basename $(notdir $(1)))
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_TAGS := optional
LOCAL_VENDOR_MODULE := true
LOCAL_MULTILIB := 64
LOCAL_OVERRIDES_MODULES := $(basename $(notdir $(1)))
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/$(patsubst %/,%,$(dir $(1)))
LOCAL_INSTALLED_MODULE_STEM := $(notdir $(1))
LOCAL_SRC_FILES := proprietary/vendor/$(1)
LOCAL_STRIP_MODULE := false
# Dependencies come from OEM files and the pinned VNDK 34 runtime.
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)
endef

$(eval $(call marvel-reteu-vendor-lib,lib64/hw/gralloc.default.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/libeffects.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/libreference-ril.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/libril.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/mediacas/libclearkeycasplugin.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/mediadrm/libdrmclearkeyplugin.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libbundlewrapper.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libdownmix.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libdynproc.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libeffectproxy.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libhapticgenerator.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libldnhncr.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libreverbwrapper.so))
$(eval $(call marvel-reteu-vendor-lib,lib64/soundfx/libvisualizer.so))
