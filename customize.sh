#! /bin/sh
PATH=/data/adb/ap/bin:/data/adb/ksu/bin:/data/adb/magisk:$PATH

busybox chmod +x "$MODPATH/action.sh" 

sh "$MODPATH/action.sh"
