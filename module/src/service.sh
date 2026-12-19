#!/system/bin/sh
MODDIR=${0%/*}
if [ -x "$MODDIR/bin/kozygiskd64" ]; then
  exec "$MODDIR/bin/kozygiskd64" stage service "$@"
elif [ -x "$MODDIR/bin/kozygiskd32" ]; then
  exec "$MODDIR/bin/kozygiskd32" stage service "$@"
fi
exit 0
