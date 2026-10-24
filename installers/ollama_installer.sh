#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh curl
curl -fsSL https://ollama.com/install.sh | sh
cd $pwddir
