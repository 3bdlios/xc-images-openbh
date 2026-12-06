#!/bin/sh
# Install AddRemote 0.3.3 and reboot only after successful installation.
set -eu

[ "$(id -u)" = 0 ] || { echo 'Run this script as root.' >&2; exit 1; }
command -v opkg >/dev/null 2>&1 || { echo 'opkg is required.' >&2; exit 1; }
command -v sha256sum >/dev/null 2>&1 || { echo 'sha256sum is required.' >&2; exit 1; }
work=$(mktemp -d /tmp/xc-addremote.XXXXXX)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
url='https://raw.githubusercontent.com/3bdlios/xc-openbh-feed/main/feeds/openbh-6.0/xconn/all/enigma2-plugin-extensions-addremote_0.3.3_all.ipk'
pkg="$work/addremote.ipk"
echo 'Downloading AddRemote 0.3.3...'
if command -v wget >/dev/null 2>&1; then
    wget -O "$pkg" "$url"
elif command -v curl >/dev/null 2>&1; then
    curl -fL -o "$pkg" "$url"
else
    echo 'wget or curl is required.' >&2
    exit 1
fi
printf '%s  %s\n' '71e1202496a3828bedba437acf154c70ab382d300eb6461cad017b1389374c52' "$pkg" | sha256sum -c -
echo 'Installing AddRemote...'
if ! opkg install "$pkg"; then
    echo 'Installation failed. No reboot. If opkg is busy, wait for the other installation to finish and retry.' >&2
    exit 1
fi
opkg status enigma2-plugin-extensions-addremote | grep -q '^Status: install ok installed$' || {
    echo 'Package installation could not be verified. No reboot.' >&2
    exit 1
}
echo 'AddRemote installed. Rebooting in 5 seconds...'
sleep 5
sync
reboot
