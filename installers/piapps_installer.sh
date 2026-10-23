#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh curl
curl -fsSL https://raw.githubusercontent.com/Botspot/pi-apps/master/install | bash
