#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
OPT="${2:-}"
PDIR="$(cd "$(dirname "$0")" && pwd)"

PAIRS="build/soong|build_soong.patch device/lineage/sepolicy|device_lineage_sepolicy.patch frameworks/base|frameworks_base.patch frameworks/native|frameworks_native.patch packages/apps/Settings|packages_apps_Settings.patch packages/modules/Connectivity|packages_modules_Connectivity.patch packages/modules/DnsResolver|packages_modules_DnsResolver.patch packages/modules/UprobeStats|packages_modules_UprobeStats.patch system/bpf|system_bpf.patch system/netd|system_netd.patch vendor/lineage|vendor_lineage.patch"

for item in $PAIRS; do
  repo="${item%%|*}"
  pf="$PDIR/${item##*|}"
  [ -s "$pf" ] || continue
  if git -C "$ROOT/$repo" apply -R --check "$pf" >/dev/null 2>&1; then
    echo "[SKIP] $repo already patched"
  else
    git -C "$ROOT/$repo" apply "$pf"
    echo "[OK]   $repo"
  fi
done

if [ "$OPT" = "--with-lowram-host" ]; then
  git -C "$ROOT/build/blueprint" am "$PDIR/optional/0001-blueprint-limit-parallelism.patch" || true
fi

echo "All required LineageOS 24.0 patches for a6ltedx (SM-A600G) applied."
