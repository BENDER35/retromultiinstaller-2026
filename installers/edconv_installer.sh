#!/bin/bash
pwddir=$(pwd)
toolname="edconv"
user="edneyosf"
repo="Edconv"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
else
    ../commonscripts/errorlast.sh "ERROR: Edconv does NOT support this architecture by the moment."
    exit 1
fi
url="https://github.com/${user}/${repo}/releases/download/${version}/Edconv-${version}-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}