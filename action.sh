#! /bin/sh

PERSISTENT_DIR="/data/adb/pairip_killer"
EXCLUDED_PKGS="$PERSISTENT_DIR/exclude"
MODPATH=${0%/*}
source $MODPATH/utils.sh

if [ -z $1 ] || [ $1 = "run" ]; then 
  ui_print "Processing package list.... (This may take a moment)"
  get_pairip_packages | while read -r pkg; do
    if [ -n "$pkg" ]; then
        ui_print "License Check found: $pkg"
        if is_package_excluded $pkg; then
          ui_print "$pkg is excluded, Skipping"
        else
          if is_package_installed_by_vending $pkg; then
            ui_print "$pkg is installed by Play Store. Skipping."
          else
            ui_print "Applying changes for $pkg"
            bypass_pairip_for_package $pkg
          fi
        fi
      fi
  done
fi

if [ $1 = "daemon" ]; then
  $MODPATH/daemon.sh &
  ui_print "Daemon started!"
fi
