#!/bin/bash
pwddir=$(pwd)
../commonscripts/instalator.sh wget curl gawk
version=$(curl -s "https://repo.vivaldi.com/archive/deb/dists/stable/main/binary-amd64/Packages" | awk '/^Version:/ {print $2; exit}' | cut -d'-' -f1)
if [ `uname -m` == "x86_64" ]; then
    arch="amd64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
elif [ `uname -m` == "armv7l" ]; then
    arch="amdhf"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: '$0' doen't support this architecture by the moment."
    exit
fi
wget -c https://downloads.vivaldi.com/stable/vivaldi-stable_${version}_${arch}.deb -O vivaldi.deb
sudo dpkg -i vivaldi.deb
sudo apt install -fy