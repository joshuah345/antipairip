# get_system_installed_packages() {
#     pm list packages -e -s
# }

NOTIF_TAG="pairip"
NOTIF_TITLE="IAmLicensed"

if ! which ui_print > /dev/null; then
    ui_print() {
        echo "$@"
    }
fi

get_user_installed_packages() {
    pm list packages -e -u
}

# If true we should have an entry matching "[package.name.com.pairip.licensecheck.LicenseContentProvider]"
package_has_licensecheck() {
    dumpsys package | grep "$1" 2>1 | grep -q -i "com.pairip.licensecheck" 
}

get_pairip_packages() {
    dumpsys package | grep com.pairip | grep ":" | grep -v "\[" | tr -d " " | cut -d "/" -f1 | uniq 
}

is_package_installed_by_vending() {
    pm dump-package "$1" | grep -q "installerPackageName=com.android.vending" 
}

# Only disable the activity here because the provider can fail. Sometimes there can also be Provider1 etc
# Also disabling the provider by itself doesn't prevent the app from launching Google Play.
bypass_pairip_for_package() {
    pm disable "$1/com.pairip.licensecheck.LicenseActivity" 2>/dev/null
}

is_package_excluded() {
    echo "$EXCLUDED_PKGS" | grep "$1" > /dev/null
}

send_notify() {
    cmd notification post --title $NOTIF_TITLE $NOTIF_TAG "$1"
}

