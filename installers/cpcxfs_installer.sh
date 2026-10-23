#!/bin/bash
../commonscripts/instalator.sh unzip wget  build-essential
wget -c https://web.archive.org/web/2019/http://cpctech.cpc-live.com/download/cpcxfs.zip
unzip -xu cpcxfs.zip
cd cpcxfs
cd src
make -f makefile.lnx clean
make -f makefile.lnx
sudo mv cpcxfs /usr/local/bin/