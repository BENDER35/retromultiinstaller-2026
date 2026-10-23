#!/bin/bash
../commonscripts/instalator.sh build-essential qmlscene qt5-qmake qtbase5-dev qtdeclarative5-dev qtdeclarative5-controls-plugin qtdeclarative5-qtquick2-plugin libqt5qml-graphicaleffects qtdeclarative5-dialogs-plugin qtdeclarative5-localstorage-plugin qtdeclarative5-window-plugin git
../commonscripts/gitinstaller.sh https://github.com/Swordifish90/cool-old-term
cd cool-old-term
cd konsole-qml-plugin
qmake
make
sudo make install