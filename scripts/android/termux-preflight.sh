#!/data/data/com.termux/files/usr/bin/bash
set +e
echo "=== MYD APK Lab Android preflight ==="
echo "Date: $(date -Iseconds)"
echo "Device: $(getprop ro.product.manufacturer) $(getprop ro.product.model)"
echo "Android: $(getprop ro.build.version.release) API $(getprop ro.build.version.sdk)"
echo "Architecture: $(uname -m)"
grep -E 'MemTotal|MemAvailable' /proc/meminfo
df -h "$HOME" "$PREFIX"
for c in java git python python3 clang cmake adb aapt apktool jadx; do
  if command -v "$c" >/dev/null 2>&1; then
    printf '%s: %s\n' "$c" "$(command -v "$c")"
  else
    printf '%s: NOT_FOUND\n' "$c"
  fi
done
java -version 2>&1
pkg list-installed 2>/dev/null | grep -E '^(openjdk|git|python|clang|cmake|termux-api)' || true
echo "=== End ==="
