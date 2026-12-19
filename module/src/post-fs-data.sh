#!/system/bin/sh
MODDIR=${0%/*}
if [ -x "$MODDIR/bin/kozygiskd64" ]; then
  exec "$MODDIR/bin/kozygiskd64" stage post-fs-data "$@"
elif [ -x "$MODDIR/bin/kozygiskd32" ]; then
  exec "$MODDIR/bin/kozygiskd32" stage post-fs-data "$@"
fi
exit 0
