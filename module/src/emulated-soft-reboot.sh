#!/system/bin/sh
MODDIR=${0%/*}
if [ -x "$MODDIR/bin/kozygiskd64" ]; then
  exec "$MODDIR/bin/kozygiskd64" stage soft-reboot "$@"
elif [ -x "$MODDIR/bin/kozygiskd32" ]; then
  exec "$MODDIR/bin/kozygiskd32" stage soft-reboot "$@"
fi
exit 0
