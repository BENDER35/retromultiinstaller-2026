#!/bin/bash
pwddir=$(pwd)
../commonscripts/instalator.sh wget
tool="yt-dlp"
if [ `uname -m` == "x86_64" ]; then
    downloadurl="https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp"
elif [ `uname -m` == "aarch64" ]; then
    downloadurl="https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp_linux_aarch64"
elif [ `uname -m` == "i686" ]; then
    downloadurl="https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp_linux_armv7l"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: RVM doen't support this architecture by the moment."
    exit 1
fi
wget -c $downloadurl -O $tool
sudo mv -f $tool /usr/local/bin/
sudo chmod a+rx /usr/local/bin/$tool