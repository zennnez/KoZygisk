#!/system/bin/sh
case "$0" in */*) MODDIR=${0%/*} ;; *) MODDIR=. ;; esac
if [ ! -f /data/adb/service.d/.nz_cleanup.sh ] && [ -f "$MODDIR/cleanup.sh" ]; then
  if [ -d /data/adb/service.d ] || mkdir -p /data/adb/service.d 2>/dev/null; then
    cp -af "$MODDIR/cleanup.sh" /data/adb/service.d/.nz_cleanup.sh 2>/dev/null || true
    chmod 0755 /data/adb/service.d/.nz_cleanup.sh 2>/dev/null || true
  fi
fi
if [ -x "$MODDIR/bin/kozygiskd64" ]; then
  exec "$MODDIR/bin/kozygiskd64" stage service "$@"
elif [ -x "$MODDIR/bin/kozygiskd32" ]; then
  exec "$MODDIR/bin/kozygiskd32" stage service "$@"
fi
log -p e -t "kozygisk-sh" "service: kozygiskd binary not found or not executable in $MODDIR/bin"
exit 1
