#!/bin/bash

# rip snailatte/sevulet, gone but not forgotten
set -euox pipefail

cd /tmp

git clone --depth 1 https://gitgud.io/atmk/libaero-qt.git
cd libaero-qt
build-and-install
cd /tmp

git clone --depth 1 https://gitgud.io/atmk/kitemviews.git
cd kitemviews
build-and-install
cd /tmp

git clone --depth 1 https://gitgud.io/atmk/gwenview-aero.git
cd gwenview-aero
build-and-install
cd /tmp

git clone --depth 1 https://gitgud.io/atmk/dolphin-aero.git
cd dolphin-aero
build-and-install
cd /tmp

git clone --depth 1 https://gitgud.io/wackyideas/linver.git
mkdir -p linver/build
cd linver/build
qmake6 ../linver.pro
make
make install
cd /tmp

git clone --depth 1 https://github.com/actuallyaridan/linux-taskmgr.git
cd linux-taskmgr
build-and-install
cd /tmp 

git clone --depth 1 https://gitgud.io/aeroshell/aeroshell-gadgets.git
cd aeroshell-gadgets
build-and-install
cd /tmp

git clone --depth 1 https://github.com/actuallyaridan/linux-explorer.git
cd linux-explorer
build-and-install
cd /tmp

git clone --depth 1 https://gitgud.io/Gamer95875/Windows-7-Better.git
mv Windows-7-Better /usr/share/themes
cd /tmp

curl -OSsL https://github.com/Neo-Kitchenfox/Geckium/releases/download/b0.20.21.2/Geckium_Public_Beta_1.19.7.zip
unzip -d /usr/share/geckium Geckium_Public_Beta_1.19.7.zip
cp -r "/usr/share/geckium/Firefox Folder" /usr/lib64/firefox


# git clone https://gitgud.io/atmk/app-store.git
# cd app-store
# git checkout flatpak
# sed -i '/target_link_libraries(app-store/i target_include_directories(app-store PRIVATE "/usr/include")' CMakeLists.txt
# build-and-install
# cd /tmp

# git clone https://github.com/ublue-os/yafti-gtk.git
# cd yafti-gtk
# git checkout f26443c8669edae05b35e20ad16fc74568637874
# git apply /ctx/patches/seven-portal-app.patch
# git apply /ctx/patches/seven-portal-desktop.patch
# cp io.github.ublue_os.yafti_gtk.desktop /usr/share/applications/seven-portal.desktop
# mkdir -p /usr/share/kin7
# cp yafti_gtk.py /usr/share/kin7