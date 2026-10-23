#!/bin/bash
pwddir=$(pwd)
if [[ `uname -m` =~ .*x86.* ]]; then
    ../commonscripts/instalator.sh wine wine-stable wine32 wine64
    sudo dpkg --add-architecture i386 && sudo apt-get -y update && sudo apt -y install wine32
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: $0 is only supported by x86 or x86_64 architectures."
    exit 1
    echo "ERROR: Wine is only supported by x86 or x86_64 architectures." > /tmp/rmierror.txt
    exit 1
fi
