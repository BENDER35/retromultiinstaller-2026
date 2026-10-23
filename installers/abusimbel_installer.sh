#!/bin/bash
pwddir=$(pwd)
$pwddir/
$pwddir/../commonscripts/instalator.sh wget unzip
echo ">>> Installing Abu Simbel Profanation DeLuxe..."
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
wget -c "https://computeremuzone.com/cont.php?f_ad=Abusimbel(deluxe)_linux.zip&f=598&sis=lnx" -O profanation.zip
unzip -xu profanation.zip
mv ProfaDeluxe-Linux profanation
chmod +x ./profanation/profanation
rm -f profanation.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh profanation
