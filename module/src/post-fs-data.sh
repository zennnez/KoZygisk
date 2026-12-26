#!/system/bin/sh
case "$0" in */*) MODDIR=${0%/*} ;; *) MODDIR=. ;; esac
if [ -x "$MODDIR/bin/kozygiskd64" ]; then
  exec "$MODDIR/bin/kozygiskd64" stage post-fs-data "$@"
elif [ -x "$MODDIR/bin/kozygiskd32" ]; then
  exec "$MODDIR/bin/kozygiskd32" stage post-fs-data "$@"
fi
log -p e -t "kozygisk-sh" "post-fs-data: kozygiskd binary not found or not executable in $MODDIR/bin"
exit 1
