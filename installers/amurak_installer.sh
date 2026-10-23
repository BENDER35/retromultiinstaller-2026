#!/bin/bash
# Amurak CBomber: bomberman game console clone
../commonscripts/instalator.sh git g++ libncurses-dev build-essential
../commonscripts/gitinstaller.sh https://github.com/Amunak/CBomber
make
sudo make install