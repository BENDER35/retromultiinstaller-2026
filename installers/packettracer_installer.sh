#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
wget -c https://archive.org/download/cisco-packet-tracer-901-mac-os-64bit/CiscoPacketTracer_901_Ubuntu_64bit.deb -O packettracer.deb
sudo dpkg -i packettracer.deb
sudo apt install -fy
rm -f packettracer.deb
cd $pwddir
