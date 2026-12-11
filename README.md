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
  configuration and service fragments. BootControl and Health use the OEM
  providers in normal system boot and separate source providers in recovery.
  The stock AIDL MediaCas example service is omitted in favor of the existing
  ROM vendor CAS APEX; its RC, instance registration and fragment have one
  owner. This does not replace the OEM Widevine APEX.
- The APKs and runtime overlays remain **presigned** and byte-preserving at
  their RETEU paths. All five code-bearing APKs and the one extension JAR
  retain embedded classes.dex. The OEM odex/vdex artifacts are not installed
  with the new ART; the eight RROs do not contain DEX. Widevine is imported as
  a prebuilt APEX with OEM bytes, canonical APEX identity and filename.
- Top-level device/ODM VINTF manifests and the device matrix are assembled
  by the device tree. Vendor fragments and the nested QSPA XML retain their
  exact filenames, subdirectories and contents. In particular, BN, BNES, DN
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
  the OEM effects, RIL, legacy gralloc and ClearKey plugins. Path-preserving
  preferred Soong vendor prebuilts select these stock ARM64 variants
  instead of also emitting the source install rules. They activate only
  when this product inherits the RETEU vendor configuration. They do not
  change proprietary bytes or claim compatibility for arbitrary consumers.
  The AOSP prebuilt ELF verifier only sees declared current-build module
  paths; it cannot bind raw OEM copy-rule dependencies or the VNDK 34 runtime
  namespace. Only the 14 OEM library selections and the two RETEU multicall
  binaries skip that module verifier. Retained blobs were checked for AArch64
  class, library SONAME and direct DT_NEEDED filename providers: OEM vendor
  paths, the pinned VNDK 34 ARM64 core/SP snapshot, and LLNDK runtime exports. This is not a check of
  resolved symbols or of generated linker namespaces.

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
