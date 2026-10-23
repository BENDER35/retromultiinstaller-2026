#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget build-essential
sudo apt install -y linux-headers-$(uname -r)
wget -c https://github.com/201853910/VMwareWorkstation/releases/download/17.0/VMware-Workstation-Full-17.6.4-24832109.x86_64.bundle -O vmware.bundle
chmod +x vmware.bundle
sudo ./vmware.bundle
rm -f vmware.bundle
cd $pwddir
