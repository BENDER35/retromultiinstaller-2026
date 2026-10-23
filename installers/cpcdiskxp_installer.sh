#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
$pwddir/../installers/wine_installer.sh
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/winemus/cpcdiskxp
wget -c https://web.archive.org/web/2019/http://www.cpcmania.com/cpcdiskxp/CPCDiskXP%20v2.5.1.zip -O cpcdiskxp.zip
unzip -ju cpcdiskxp.zip
rm -f cpcdiskxp.zip
chmod +x *.exe
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh cpcdiskxp