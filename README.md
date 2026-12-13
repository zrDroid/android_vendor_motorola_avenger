# Marvel RETEU vendor input for crDroid 17.0

This branch packages the audited Motorola XT2605-2 / marvel vendor and embedded
ODM payload from RETEU Android 17 **A171WEH.36-31**. The immutable comparison
baseline is [`b3195cfe`](https://github.com/zrDroid/android_vendor_motorola_avenger/tree/b3195cfe0baf1dbb6015f012093211c33b025bae).
`AUDIT.json` describes that historical extraction, not the current install
counts. The Phase 2 comparison established 2,707 byte-identical files out of
2,710 OEM paths (two line-ending-only changes and generated vendor build props),
with 281 stock links accounted for by equivalent targets. No firmware or
proprietary blob changes are introduced by this branch.

Check out at `vendor/motorola/marvel` using the pinned local manifest supplied
with the matching [device bring-up](https://github.com/zrDroid/android_device_motorola_avenger).
This is a conventional extracted vendor input, not a flashable vendor image.
The build consumes the separately verified Phase 3A kernel and DLKM inputs.

## Ownership in the experimental product

- Normal-mode OEM HALs retain their stock binaries, dependencies, init,
  configuration and service declarations where hardware-specific. BootControl
  uses the ROM Qualcomm V1 provider in both boot modes (distinct normal and
  recovery binaries); Health keeps the RETEU V2 provider for normal boot and
  the existing separate recovery provider.
  The stock AIDL MediaCas example service is omitted in favor of the existing
  ROM vendor CAS APEX; its RC, instance registration and fragment have one
  owner. This does not replace the OEM Widevine APEX.
- The APKs and runtime overlays remain **presigned** and byte-preserving at
  their RETEU paths. All five code-bearing APKs and the one extension JAR
  retain embedded classes.dex. The OEM odex/vdex artifacts are not installed
  with the new ART; the eight RROs do not contain DEX. Widevine is imported as
  a prebuilt APEX with OEM bytes, canonical APEX identity and filename.
- Top-level device/ODM VINTF manifests and the device matrix are assembled
  by the device tree. Non-overlapping Vendor fragments and nested QSPA retain
  their filenames and bytes. RETEU WLAN/hostapd/supplicant, sensors, Bluetooth
  audio and Health declarations enter the standard and volcano manifests as
  the original XML inputs, not as second same-path fragments. BN, BNES, DN
  and DNES are kept separate; the owning device tree selects the OEM SKU.
- Build-generated linkage, passwd/group, filesystem metadata, ODM build
  properties and the compiled split SEPolicy are not overlaid by OEM
  outputs. Their raw counterparts remain in `proprietary/` for comparison.
  The device tree carries the measured RETEU differences for AIDs,
  filesystem capabilities and the vendor linker exports. There is no
  permissive policy or OEM precompiled CIL fallback here.
- The AOSP DLKM compatibility rule makes the original
  `/vendor/lib/modules -> /vendor_dlkm/lib/modules` link. The other 280
  OEM link targets are retained. The generic vendor shell, awk,
  logwrapper and dumpsys come from the ROM; the two OEM multicall packages
  override the equivalent base package selections to preserve the OEM
  alias layout (including Motorola-specific toolbox applets).
- Selected inherited AOSP library names have the same normal-mode paths as
  the OEM effects, RIL, legacy gralloc and fallback HAL libraries. Path-preserving
  preferred Soong vendor prebuilts select these stock ARM64 variants
  instead of also emitting the source install rules. They activate only
  when this product inherits the RETEU vendor configuration. They do not
  change proprietary bytes or claim compatibility for arbitrary consumers.
  The AOSP prebuilt ELF verifier only sees declared current-build module
  paths; it cannot bind raw OEM copy-rule dependencies or the VNDK 34 runtime
  namespace. Only the explicitly selected OEM provider replacements skip
  that module verifier. Retained blobs were checked for AArch64
  class, library SONAME and direct DT_NEEDED filename providers: OEM vendor
  paths, the pinned VNDK 34 ARM64 core/SP snapshot, and LLNDK runtime exports. This is not a check of
  resolved symbols or of generated linker namespaces.

## Kati install ownership

- The non-APEX ROM AIDL V2 ClearKey service owns the binary, RC and VINTF;
  the ROM supplies the two generic legacy DRM/CAS plugins via base_vendor.mk.
  The CAS plugin is separate from the ClearKey AIDL HAL. The ROM CAS APEX
  continues to own CAS service registration. RETEU's Widevine APEX is separate:
  its manifest registers V1 IDrmFactory/widevine and its payload carries its
  own binary, RC and libcrypto. liboemcrypto.so, OEM TEE/DRM libraries,
  qcom_widevine_licenses.pfm, and the independent wfdhdcp service stay installed.
- Soong emits install recipes even for some source modules that are not
  selected for packaging. For retained same-path OEM binaries/libraries, the
  existing Marvel-only preferred-prebuilt mechanism removes the competing
  binary recipes. Seven OEM RC files retain the byte-identical directives and
  service names under RETEU-owned `.reteu.rc` destinations; this keeps the
  separate source-init recipe from colliding. No source provider RC is selected
  for those OEM binaries. In particular, the original audio declaration still
  precedes RETEU's `_64.rc` override.
- The ROM owns the ARM64 BoringSSL binary and matching RC, including the
  original early self-test enforcement, so it tests the matching ROM crypto.
  BootControl's RC and service manifest match RETEU byte-for-byte; the
  frozen BootControl AIDL/HIDL libraries come from the same source graph.
  Stock payloads not installed by this profile are kept as extraction evidence.

## Verification and limits

Validated the effective copy sources and paths, same-path prebuilt inputs,
module selectors, stock SKU source files, exact ELF SONAMEs for the
colliding libraries, embedded DEX and ZIP integrity. The owning Android
build rules for vendor DLKM, APK packaging, VINTF, and inherited vendor
module overrides were reviewed. This is not a full Soong/Kati traversal,
generated target-files inspection, or boot test.

Before flash authorization, inspect target-files for correct file modes and
capabilities, provider and VINTF ownership, native dependency/linker closure
(including the VNDK 34 runtime for the old OEM contracts), enforcing policy,
recovery, both DLKM images, EROFS geometry, and preserved APEX/APK bytes and
signatures. Physical SKU, FBE/KeyMint/StrongBox, modem/IMS, display, camera,
audio, fingerprint, sensors, power management and recovery USB/fastbootd
remain hardware validation gates.
