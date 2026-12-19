#!/system/bin/sh
MODDIR=${0%/*}
if [ -x "$MODDIR/bin/kozygiskd64" ]; then
  exec "$MODDIR/bin/kozygiskd64" stage post-mount "$@"
elif [ -x "$MODDIR/bin/kozygiskd32" ]; then
  exec "$MODDIR/bin/kozygiskd32" stage post-mount "$@"
fi
exit 0
