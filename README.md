<div align="center">
  <img src="https://i.imgur.com/k5tUT1V.png" alt="LineageOS Logo" width="300" />
  <h1>LineageOS 24.0</h1>
  <p><strong>Samsung Galaxy A6 (2018) — SM-A600G (<code>a6ltedx</code>)</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Android-17-167C80?style=for-the-badge&logo=android&logoColor=white" alt="Android 17" />
    <img src="https://img.shields.io/badge/Kernel-Linux_3.18.140-167C80?style=for-the-badge&logo=linux&logoColor=white" alt="Linux 3.18.140" />
    <img src="https://img.shields.io/badge/SELinux-Enforcing-2EA043?style=for-the-badge" alt="SELinux Enforcing" />
  </p>
</div>

---

### Device & Build Overview

| Parameter | Specification |
| :--- | :--- |
| **Device** | Samsung Galaxy A6 (2018) (`SM-A600G`) |
| **Codename / Target** | `a6ltedx` (`a6lte`) |
| **Platform** | Samsung Exynos 7870 (`universal7870`) |
| **LineageOS Version** | `lineage-24.0` (Android 17) |
| **Kernel Version** | Linux `3.18.140` (GPLv2) |
| **SELinux Status** | Enforcing |

---

### Source Repositories (`lineage-24.0`)

| Component | Repository | Description |
| :--- | :--- | :--- |
| **Kernel Source (GPLv2)** | [ReQoRB/android_kernel_samsung_exynos7870](https://github.com/ReQoRB/android_kernel_samsung_exynos7870/tree/lineage-24.0) | Linux 3.18.140 kernel source for Exynos 7870 |
| **Device Tree** | [ReQoRB/android_device_samsung_a6ltedx](https://github.com/ReQoRB/android_device_samsung_a6ltedx/tree/lineage-24.0) | Device-specific configuration (`SM-A600G`) |
| **Common Device Tree** | [ReQoRB/android_device_samsung_universal7870-common](https://github.com/ReQoRB/android_device_samsung_universal7870-common/tree/lineage-24.0) | Shared Exynos 7870 platform tree |
| **Vendor Blobs** | [ReQoRB/android_vendor_samsung_a6ltedx](https://github.com/ReQoRB/android_vendor_samsung_a6ltedx/tree/lineage-24.0) | Proprietary device binaries (`SM-A600G`) |
| **Common Vendor Blobs** | [ReQoRB/android_vendor_samsung_universal7870-common](https://github.com/ReQoRB/android_vendor_samsung_universal7870-common/tree/lineage-24.0) | Shared Samsung Exynos 7870 proprietary vendor files |
| **Manifest & Patches** | [`local_manifests/a6ltedx.xml`](local_manifests/a6ltedx.xml) &bull; [`patches/`](patches/) &bull; [`apply_patches.sh`](patches/apply_patches.sh) | Local manifest and required source patches |
| **GApps EROFS Fix** | [`tools/a6ltedx-mindthegapps17-erofs-fix/`](tools/a6ltedx-mindthegapps17-erofs-fix/) | Recovery flashable EROFS-APEX workaround for MindTheGapps 17.0 |

---

### Build Instructions

#### 1. Initialize LineageOS Source
```bash
mkdir -p ~/lineage && cd ~/lineage
repo init -u [https://github.com/LineageOS/android.git](https://github.com/LineageOS/android.git) -b lineage-24.0 --git-lfs
```

#### 2. Configure Local Manifest & Sync Repositories
```bash
mkdir -p .repo/local_manifests
curl -fsSL [https://raw.githubusercontent.com/ReQoRB/lineage-24.0-a6ltedx/main/local_manifests/a6ltedx.xml](https://raw.githubusercontent.com/ReQoRB/lineage-24.0-a6ltedx/main/local_manifests/a6ltedx.xml) \
  -o .repo/local_manifests/a6ltedx.xml
repo sync -c -j$(nproc --all) --no-clone-bundle --no-tags
```

#### 3. Apply Required Source Patches
```bash
git clone [https://github.com/ReQoRB/lineage-24.0-a6ltedx.git](https://github.com/ReQoRB/lineage-24.0-a6ltedx.git) /tmp/lineage-24.0-a6ltedx
/tmp/lineage-24.0-a6ltedx/patches/apply_patches.sh "$PWD"
```

#### 4. Start the Build
```bash
source build/envsetup.sh
breakfast a6lte
mka bacon
```

---

### MindTheGapps 17.0 (EROFS-APEX Fix)

> [!IMPORTANT]
> MindTheGapps 17.0 ships Google Play Services inside an EROFS APEX that Linux `3.18.140` cannot mount natively. Flash the signed `a6ltedx-mindthegapps17-erofs-fix.zip` from [Releases](https://github.com/ReQoRB/lineage-24.0-a6ltedx/releases) right after MindTheGapps 17.0 to extract GMS cleanly into `/system/product/` and preserve it across future updates via `addon.d`.

---
