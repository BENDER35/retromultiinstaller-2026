#!/bin/bash
pwddir=$(pwd)
toolname="crosslib"
toolurl="https://github.com/Fabrizio-Caruso/CROSS-LIB"
setuppath="/opt/linuxemus"
$pwddir/../commonscripts/instalator.sh git python3 build-essential make ncurses-bin python3 default-jre
source $pwddir/../commonscripts/makeopenchangetodir.sh $setuppath
$pwddir/../installers/z88_installer.sh
$pwddir/../commonscripts/gitinstaller.sh $toolurl $toolname
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname