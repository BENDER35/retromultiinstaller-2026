#!/bin/bash
#OpenMSX
../commonscripts/instalator.sh openmsx openmsx-catapult wget unzip
wget -c https://web.archive.org/web/2023/http://bluemsx.msxblue.com/rel_download/blueMSXv282full.zip
unzip -u blueMSXv282full.zip Machines/*
sudo mv Machines/* /usr/share/openmsx/systemroms
../commonscripts/createshortcuts.sh openMSX-Catapult
../commonscripts/createshortcuts.sh openmsx
