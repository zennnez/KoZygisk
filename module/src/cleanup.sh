#!/system/bin/sh
# Remove runtime directories left by older KoZygisk versions.
rm -rf -- /data/system/kozygisk
rm -rf -- /data/system_de/kozygisk

# Restore clean module.prop description when disabled or uninstalled.
MODDIR="/data/adb/modules/kozygisk"
if [ ! -d "$MODDIR" ] || [ -f "$MODDIR/disable" ]; then
  if [ -f "$MODDIR/module.prop.orig" ]; then
    cp -af "$MODDIR/module.prop.orig" "$MODDIR/module.prop" 2>/dev/null || true
  fi
  rm -f -- /data/adb/service.d/.nz_cleanup.sh
fi
