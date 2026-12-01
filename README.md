<p align="center">
  <img src="https://xdaforums.com/proxy.php?image=https%3A%2F%2Fi.imgur.com%2Fk5tUT1V.png__LOGO__hash=d45b54ad50fa2c2489fe487632e77e5f" width="180" alt="LineageOS" />
</p>

<h3 align="center">LineageOS 24.0 &bull; Samsung Galaxy A6 (2018)</h3>

<p align="center">
  <code>Android 17</code> &bull;
  <code>Linux 3.18.140</code> &bull;
  <code>SM-A600G (a6ltedx)</code> &bull;
  <code>SELinux Enforcing</code>
</p>

---

### Source Repositories (`lineage-24.0`)

| Component | Repository |
| :--- | :--- |
| **Kernel Source (GPLv2)** | [ReQoRB/android_kernel_samsung_exynos7870](https://github.com/ReQoRB/android_kernel_samsung_exynos7870/tree/lineage-24.0) |
| **Device Tree (SM-A600G)** | [ReQoRB/android_device_samsung_a6ltedx](https://github.com/ReQoRB/android_device_samsung_a6ltedx/tree/lineage-24.0) |
| **Common Device Tree** | [ReQoRB/android_device_samsung_universal7870-common](https://github.com/ReQoRB/android_device_samsung_universal7870-common/tree/lineage-24.0) |
| **Vendor Blobs (SM-A600G)** | [ReQoRB/android_vendor_samsung_a6ltedx](https://github.com/ReQoRB/android_vendor_samsung_a6ltedx/tree/lineage-24.0) |
| **Common Vendor Blobs** | [ReQoRB/android_vendor_samsung_universal7870-common](https://github.com/ReQoRB/android_vendor_samsung_universal7870-common/tree/lineage-24.0) |
| **Manifest & Patches** | [`local_manifests/a6ltedx.xml`](local_manifests/a6ltedx.xml) &bull; [`patches/`](patches/) &bull; [`apply_patches.sh`](patches/apply_patches.sh) |
| **GApps EROFS Fix** | [`tools/a6ltedx-mindthegapps17-erofs-fix/`](tools/a6ltedx-mindthegapps17-erofs-fix/) |

> [!NOTE]
> Hardware target is **SM-A600G (`a6ltedx`)**. For Exynos 7870 tree unification, builds are compiled under the unified `a6lte` lunch target (`TARGET_OTA_ASSERT_DEVICE := a6lte,a6ltedx`).

### Reproducing the Build

~~~bash
mkdir -p ~/lineage && cd ~/lineage
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/ReQoRB/lineage-24.0-a6ltedx/main/local_manifests/a6ltedx.xml \
  -o .repo/local_manifests/a6ltedx.xml
repo sync -c -j$(nproc --all) --no-clone-bundle --no-tags

git clone https://github.com/ReQoRB/lineage-24.0-a6ltedx.git /tmp/lineage-24.0-a6ltedx
/tmp/lineage-24.0-a6ltedx/patches/apply_patches.sh "$PWD"

source build/envsetup.sh
breakfast a6lte
mka bacon
~~~

### MindTheGapps 17.0 (EROFS-APEX Fix)

MindTheGapps 17.0 ships Google Play Services inside an EROFS APEX that Linux `3.18.140` cannot mount natively. Flash the signed `a6ltedx-mindthegapps17-erofs-fix.zip` from [Releases](https://github.com/ReQoRB/lineage-24.0-a6ltedx/releases) right after MindTheGapps 17.0 to extract GMS cleanly into `/system/product/` and preserve it across future updates via `addon.d`.
