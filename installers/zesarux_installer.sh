#!/bin/bash
pwddir=$(pwd)
software="zesarux"
#carpeta="zesarux" #codigo del raiz del proyecto
carpeta="zesaruxpack" #codigo comprimido zesarux
latestversionurl="http://51.83.33.13/check_updates/stable.txt"
versionpack=$(wget $latestversionurl -q -O -)
if [ "$versionpack" == "" ]; then
    versionpack="12.1"
fi
echo "ZESarUX $versionpack"
$pwddir/../commonscripts/instalator.sh git build-essential git gcc make libncurses-dev libssl-dev xorg-dev libpulse-dev libsndfile1-dev libasound2-dev wget
#Desde codigo del github del proyecto (metodo NO recomendado por el autor porque son versiones de prueba).
#$pwddir/../commonscripts/gitinstaller.sh https://github.com/chernandezba/zesarux
#Desde el código comprimido en releases
wget -c https://github.com/chernandezba/zesarux/releases/download/ZEsarUX-$versionpack/ZEsarUX_src-$versionpack.tar.gz -O $software.tar.gz
tar -zxvf $software.tar.gz
mv ZEsarUX-$versionpack $carpeta
# zesaruxpack para codigo comprimido zesarux para codigo del raiz del proyecto
cd $carpeta
# compilar
git pull
cd src
./configure
make
sudo make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh zesarux