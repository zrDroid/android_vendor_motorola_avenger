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

## Bluetooth Audio: legacy OEM private ABI

Do not prefer the RETEU session ELF libraries over the source Soong modules.
In this Soong release, the partition invariant compares declared ownership,
not the final installed image variant: the source AIDL session library is
`vendor_available` and also serves device system and host; `vendor: true`
is not equivalent. Adding `vendor_available` alone would give a nonempty
prebuilt source to the system variant too. This branch's generic
`target.vendor.srcs` handling is for source library compilers, not the
prebuilt's source supplier.

Keep both ROM session modules and their headers in Soong. Package the two
unmodified OEM session libraries in Marvel's existing embedded ODM, at
`/vendor/odm/lib64`. Android exposes it via `/odm/lib64`; its standard
vendor and SP-HAL namespaces search that directory before `/vendor/lib64`,
while the framework system namespace does not search it. No partition,
linker configuration, policy, source patch or ABI waiver is added. Neither
OEM library is advertised as a compile-time provider. Preferred OEM
plug-ins at the original vendor HAL paths keep their original binaries;
their dependencies resolve by the unchanged SONAMEs.

The selection is necessary for the OEM C++ ABI: RETEU's
`audio.bluetooth.default.so` imports the no-argument
`BluetoothAudioSession::IsSessionReady()`, while the ROM AIDL session
implementation uses `IsSessionReady(bool)`. The RETEU AIDL session uses
the frozen Bluetooth Audio V3 NDK interface; the ROM source uses V6. Keep
the existing QTI Bluetooth provider, V3 dependencies and HIDL interfaces
unchanged. This is an ELF/source comparison, not device playback evidence.

The remaining same-path preferred prebuilts were checked against their
source partition, architecture and exposed headers. In particular
`libeffects` retains its re-export, and Wi-Fi client headers are a
separate source module. The optional source `downmixtest` uses internal
source headers; it is not part of this OEM effects product and is not
validated against the blob. No production source consumer needing those
private downmix headers was identified; source static effect tests are
outside the shared OEM selections.

After `m nothing`, inspect packaged paths for both embedded ODM session
libraries and the source system/host variants. Confirm library resolution
and test non-offloaded/offloaded A2DP, SCO and BLE audio on actual RETEU
hardware. Do not equate graph generation with audio validation.

## Generated install graph: RFS, CneApp, and display

The paired Device Draft selects stock RETEU graphics; Qualcomm's alternate
sm8650 display namespace is not exported to Make for Marvel. Qualified
Soong references still resolve against the same sm8650 source namespace,
and the QSSI system-side display/header namespaces, boot control, IPA,
dataservices, thermal and WLAN exports are unchanged. This is a product
provider decision, not a duplicate-rule exception. Retain the original
RETEU Composer3 V2 service, Allocator V1 service, their init and VINTF
registration, HIDL Mapper 4.0, Gralloc, DRM, Demura, panel, display boot
setup, Adreno links and proprietary interfaces. The stock Composer also
uses the Allocator V2 *client* library from VNDK 34; do not infer its
client dependency from its allocator service manifest. The alternate CAF
Composer advertises V3 and is not interchangeable with this cohort.
Direct ELF dependencies of the seven inspected display binaries/libraries
are present by basename in the RETEU payload, ARM64 VNDK 34, or platform
runtime; this does not prove runtime symbol resolution or panel operation.

The generated d61a2d2 install report was reconciled path by path:
72 RFS links are owned by Qualcomm common and the additional
`rfs/msm/mpss/readonly/vendor/fsg` link by LineageOS hardware/motorola.
The Qualcomm Core Utils module owns the CneApp JNI symlink. Explicitly
select these upstream modules: merely deleting Marvel's copy would not
ensure that an emitted rule is actually packaged. Their 74 destinations
and targets are unchanged. Nine non-overlapping RETEU links remain in
this tree, including the distinct `rfs/msm/mpss/readonly/fsg -> /fsg`,
the WLAN firmware links and the Adreno links.

The CneApp APK DEX loads `vndfwk_detect_jni.qti_vendor`. The app link
still points to the exact stock JNI binary at its original vendor path,
which in turn requires the matching stock `libqti_vndfwk_detect_vendor`.
Use the already gated vendor-only prebuilt preference for that pair rather
than parallel CopyFiles rules. The two unsuffixed, mixed-variant detector
mirrors and the private RETEU `libdrm.so` are staged in existing embedded
ODM: stock vendor clients resolve their original SONAMEs there and the
ROM keeps its source build variants. This uses the same standard linker
lookup as the previously verified Bluetooth graph change. No new
partition or loader policy is introduced.

Compare Make's evaluated `PRODUCT_COPY_FILES` with the generated Soong
rules as well as running a duplicate-only scan on the latter. The input
duplicate report enumerates all 75 reported Soong-only conflicts, not the
full Soong-versus-Make intersection. No complete generated graph for
this revision or device validation has been run here.

## Provider ownership: eight secondary VINTF collisions

The `a6736a85` Marvel Soong install file has no repeated direct destinations.
It still had eight destinations shared by a prebuilt XML copy and an
unconditional `copy-vintf-manifest-checked` recipe. That macro runs
`assemble_vintf`; it is not just a dependency. Decisions below cover the
service, init, metadata and private dependencies together.

| HAL | Installed provider and evidence |
| --- | --- |
| Thermal | RETEU V1, original binary/RC/fragment, engine and configs. The stock ELF has Motorola skin temperature inputs and an event monitor; the CAF V3 Volcano tables do not establish equivalence. Marvel excludes only the alternate thermal HAL/fuzzer Blueprint via the existing product source-root filter, not the shared thermal interface or land. |
| USB port | RETEU V1 binary, RC, fragment and the OEM ConfigFS setup. The alternate V3 source uses different sysfs/init controls. No change to USB Gadget selection or standard recovery. |
| Memtrack | CAF source V1, whose original service path, init bytes and VINTF bytes match the OEM inputs. Both implementations use the same three KGSL proc accounting paths and stable interface, with no RETEU-only shared dependencies. |
| NFC | RETEU V1 binary and private NXP library, exact stock init contents and both NFC interfaces. The stock service is property-started after SKU/firmware config selection; the source service's early init is different. Preserve the stock eSE HIDL library in existing embedded ODM: the public NFC AIDL hashes match, but the stock eSE HIDL hash chain differs from source. |
| Power | RETEU V4 binary, unchanged init and settings. The unselected source alternative registers V7 under the same Binder instance; its XML must not describe the V4 stock service. |
| Tetheroffload | RETEU ipacm/diag, configs, RC, V1 XML and private `liboffloadhal`/`libipanat` cohort. `ipacm` uses private C++ interfaces and the shipped IPA kernel UAPI. The supported Qualcomm BoardConfig opt-out avoids exporting the competing source copy rules. Configs match source byte-for-byte; stock diag init already creates the IPA data directory. |
| Vibrator | RETEU V2 service, original RC and its stock impl/effect/offload ELFs. The source V2 contract alone does not preserve AAC/RichTap and AwInic/TikTap behavior or the Motorola calibration init. |
| QSPA | Core Utils source service, RC/VINTF and frozen V1 interface (same service, init directives, sysfs inputs and V1 hash). Keep RETEU QSPA boot flags, nested NAV fragment, disabled RC and unrelated QSPM/QCC. |

A preferred ELF can suppress the corresponding source ELF install without
suppressing generated source RC/VINTF recipes. For stock USB, NFC and
Vibrator, the stock RC bytes get dedicated `.reteu.rc` destinations; the
unchanged stock XML is consumed by the base and Volcano assembled manifests.
Stock Power is also an assembled-manifest input, not a second `power.xml`
recipe. Unselected source recipes may thus remain in the graph without being
installed; check the selected graph to confirm there is only one provider.
Only the seven verified, exact frozen AIDL versions switch to the existing
source **vendor** stub variants; their system and host variants remain
untouched. No blob bytes, model/SKU triggers or global sources change.

The nine GNSS duplicates keep the existing RETEU copy set. Six donor inputs
are identical, whereas Izat/LOWI/QSAP inputs differ in agent/RTT behavior or
seccomp policy. The generated compliance notice keeps its canonical path;
the original stock notice is still installed under `NOTICE.reteu.xml.gz`.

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

## Evaluated Make copy ownership

The supplied 2,982 CopyFiles entries match the saved Soong variables in
order. Make's first-destination rule leaves 2,979 winners. The older
RETEU handheld permissions copy is byte-identical to the already winning
framework XML and is now omitted; framework material Pyxis and the
non-48-kHz Effect_Tick remain the winning ROM audio copies, unchanged.

Keep the Motorola RKP client as the preferred Marvel-only vendor binary
at the original `rkp_factory_extraction_tool64` path. Its factory script
uses Motorola's arguments and keeps its original init/KeyMint/Widevine
providers. Keep the stock v300 Keystore feature XML's bytes in the same
permissions directory under a RETEU basename. SystemConfig reads it by
directory and does not depend on the old basename. Do not select the
alternate nonsecure KeyMint APEX or its v500 feature.

Select the two ROM vendor charging images by their concrete modules:
the installed PNG bytes match RETEU, and the charger/init selection is
unchanged. Retain the source vendor libraries for the ROM dumpsys and
filesystem tools. The removed ROM-alternate binderdebug blob only had
the uninstalled RETEU dumpsys as a direct stock consumer; com_fastbootd
needs the libsparse SONAME but imports no symbols from that library and
has no dynamic-symbol lookup. The RETEU blobs remain in the source tree.

This is not a blanket resolution of generated-versus-copy collisions.
Keep the remaining stock and source ABI choices unchanged pending
provider validation; see the paired device-draft notes.

## Residual native provider checks

Twenty-one more previously duplicated native paths have one intended owner.
These are ABI-evidenced product choices, not a bulk generated-interface
replacement. Raw RETEU archives stay intact.

- **RETEU, exact bytes and path:** the existing Audio HAL configuration
  and service use Audio Core 7.1, Audio Effects 7.0, USB audio and remote
  submix. The selected Sensors Multi-HAL config loads the RETEU dynamic
  sensor module, which exports the expected Sensors 2.1 sub-HAL entry
  point. Retain the nine named audio core/effects/SoundTrigger fallback modules
  as well, without changing the order or manifest. Select these hardware
  implementations only as gated same-name vendor prebuilts.
  Host/system variants are not replaced; the current source counterparts
  install to the same vendor-only `lib64/hw` paths. No private companion
  ABI (HIDL transport, audio utils, HID parser, etc.) is assumed equivalent.
- **RETEU cplay and libtinycompress:** keep the vendor-only pair and the
  actual AGM plugin behavior. The old graph has only source cplay as a
  reverse install dependency of the source library; cplay itself is now
  the RETEU provider. The stock library loads RETEU sndcardparser by name.
  Keep all AGM/config dependencies and verify that the fresh graph has no
  additional compile-time consumer of the source library's private headers.
- **RETEU sg_write_buffer plus source libsgutils2:** preserve the writer
  byte-for-byte, select the matching vendor implementation of the source
  SG C API (used also by the source reader). All 12 unversioned stock
  imports are exported by the pinned Android 17 r1 source in a standalone
  host compilation. The pinned writer source and stock ELF have the same
  utility version. Do not select the reader if it was not needed elsewhere.
  No SCSI/UFS write operation is part of verification.
- **Source libasyncio.vendor, libjson and libsuspend.vendor:** the source
  AIO library supplies all four C imports of RETEU com_fastbootd, with
  the same kernel AIO argument/struct layout seen in the stock ELF.
  Source json-c and RETEU are 0.12.99; the compiled source exports the
  same 100 symbols, including all six used by the stock pd-mapper group.
  RETEU memtest_mode names libsuspend in DT_NEEDED but imports no symbols
  from it, does not look it up dynamically, and the stock library has no
  initializer to preserve. Keep the existing source vendor variant as
  the SONAME provider, without changing any system/host/recovery variants.

The standalone symbol checks do not replace evidence from the current
Android ARM64 graph and emitted ELFs. The final gate is one selected
installer for each path, exact bytes for retained stock paths, and no
change to land's providers. Prior Bluetooth, graphics, Widevine,
KeyMint, radio and RETEU firmware choices are unchanged.

## Source-owned display interface follow-up

The active vendor Makefile now selects 39 additional generated QTI display interface vendor variants. Matching available interface hashes and versioned imports were checked against the actual RETEU ARM64 ELFs and the LineageOS interface projects selected by crDroid's manifest. Composer3 V1 (different imported Composer3 version), HIDL composer 1.0 and mapper 2.0 remain unresolved. Stock display implementations and helpers remain unchanged. The source-owned total is 146; the raw copy list contains 2,309 rules, with 100 projected unresolved paths from the December 14 graph. No complete generated graph or runtime test is claimed. The device's existing setup-makefiles.py now stages the native extract-utils output directly from the retained blob directory without replacing active packaging.

## Native extract-utils packaging integration

The generated RETEU archive supplied on December 14 contained 1,447 modules.
The integrated child namespace in `proprietary/Android.bp` retains 1,346
ordinary modules (1,062 shared libraries, 227 executables, 57 shell scripts)
with their extracted dependencies and normal ELF checks enabled. It is
exported and enabled only for Marvel. Four nonoverlapping same-name
module identities receive a Marvel suffix; their installed stems are
unchanged. Five 32-bit files and the extension JAR retain their raw
copy rules. Existing global preferred prebuilts, signed applications,
APEX, firmware, boot and VINTF ownership stay intact.

The last 96 source-owned libraries are first conventional integration
candidates, not proven ABI replacements. Four retained compatibility
ELFs (display composer3 V1, HIDL composer 1.0, mapper 2.0 and TensorFlow
Lite C) are installed by unique, checked prebuilt modules in the
existing embedded ODM. Generated consumers reference the retained
compatibility modules. No OEM binary is patched or deleted.

The active raw copy count is 863 (originally 2,455). The exact old
246 copy/source intersections are eliminated in the static projection;
none of the 1,346 new module destinations intersects the previous
direct Soong install recipes. This is not a new successful Soong/Kati
run. The first graph-only check must verify actual source selector
availability, namespace/partition variant resolution and ELF dependency
availability. A native build must then establish the actual ABI checks.
The remaining raw DSP/32-bit/custom paths still require the existing
raw-ELF copy setting; do not remove it prematurely.
