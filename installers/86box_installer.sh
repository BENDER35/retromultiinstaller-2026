#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget jq
user="86Box"
repo="86Box"
latest=$(wget -q "https://api.github.com/repos/${user}/${repo}/releases/latest" -O -)
url=$(echo "$latest" | jq -r '.assets[] | select(.name | test("Linux-x86_64.*AppImage")) | .browser_download_url' | head -n 1)
if [ -z "$url" ] || [ "$url" = "null" ]; then
    $pwddir/../commonscripts/errorlast.sh "ERROR: Could not find 86Box AppImage."
    exit 1
fi
../commonscripts/appimageinstaller.sh 86Box "$url"
