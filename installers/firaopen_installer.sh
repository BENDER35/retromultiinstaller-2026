#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
$pwddir/../commonscripts/gitinstaller.sh https://github.com/bBoxType/FiraSans
sudo cp -rp FiraSans /usr/share/fonts/
sudo fc-cache -f -v
cd $pwddir
