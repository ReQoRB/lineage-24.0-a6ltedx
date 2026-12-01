# LineageOS 24.0 (Android 17) — Samsung Galaxy A6 (2018) | SM-A600G (`a6ltedx`)

Unofficial, `release-keys` signed LineageOS 24.0 releases, local manifest, platform compatibility patches (Linux 3.18 / BPF / Exynos 7870), and open-source EROFS GApps fix tooling for **Samsung Galaxy A6 (2018) — SM-A600G (`a6ltedx`)**.

> **Codename Note:** Hardware target is **SM-A600G (`a6ltedx`)**. For Exynos 7870 LineageOS tree unification, the build target and output archive use the unified `a6lte` codename (`TARGET_OTA_ASSERT_DEVICE := a6lte,a6ltedx`).

## Sources (`lineage-24.0`)
- **Kernel:** [ReQoRB/android_kernel_samsung_exynos7870](https://github.com/ReQoRB/android_kernel_samsung_exynos7870/tree/lineage-24.0) (Linux `3.18.140`)
- **Device Tree:** [ReQoRB/android_device_samsung_a6ltedx](https://github.com/ReQoRB/android_device_samsung_a6ltedx/tree/lineage-24.0)
- **Common Device Tree:** [ReQoRB/android_device_samsung_universal7870-common](https://github.com/ReQoRB/android_device_samsung_universal7870-common/tree/lineage-24.0)
- **Vendor Blobs:** [ReQoRB/android_vendor_samsung_a6ltedx](https://github.com/ReQoRB/android_vendor_samsung_a6ltedx/tree/lineage-24.0) & [ReQoRB/android_vendor_samsung_universal7870-common](https://github.com/ReQoRB/android_vendor_samsung_universal7870-common/tree/lineage-24.0)

## Reproducing the Build from Source
1. Initialize the LineageOS 24.0 workspace and fetch `a6ltedx.xml`:
~~~bash
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/ReQoRB/lineage-24.0-a6ltedx/main/local_manifests/a6ltedx.xml -o .repo/local_manifests/a6ltedx.xml
repo sync -c --no-clone-bundle --no-tags
~~~
2. Apply the required Linux 3.18 / Android 17 platform patches (pass `--with-lowram-host` on memory-constrained build servers):
~~~bash
git clone https://github.com/ReQoRB/lineage-24.0-a6ltedx.git /tmp/a6ltedx-meta
/tmp/a6ltedx-meta/patches/apply_patches.sh "$PWD"
~~~
3. Build:
~~~bash
source build/envsetup.sh
breakfast a6lte
mka bacon
~~~

## MindTheGapps 17.0 EROFS-APEX Fix
MindTheGapps 17.0 ships `com.google.android.gms` inside an EROFS APEX (`com.google.android.gmssystem.prodvic.apex`), which Linux `3.18.140` cannot mount natively. The open-source recovery script under `tools/a6ltedx-mindthegapps17-erofs-fix/update-binary` (packaged and signed as `a6ltedx-mindthegapps17-erofs-fix.zip` in [Releases](https://github.com/ReQoRB/lineage-24.0-a6ltedx/releases)) extracts `PrebuiltGmsCoreVic.apk` and its XML configs via Lineage Recovery `fsck.erofs` into `/system/product/` and updates `/system/addon.d/30-gapps.sh` for persistence across dirty flashes.
