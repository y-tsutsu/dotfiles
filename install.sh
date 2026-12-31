#!/bin/bash

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$DOTFILES_DIR/scripts/install_common.sh"
cd "$HOME"

install_base
install_development_tools

# Debian / VMware 向けの追加パッケージ
sudo apt install -y open-vm-tools open-vm-tools-desktop subversion subversion-tools
sudo apt install -y emacs texinfo libncurses5-dev meld fonts-inconsolata graphviz doxygen \
    cifs-utils arc-theme libgles2-mesa-dev libegl1-mesa-dev xorg-dev

install_languages
install_docker

# Visual Studio Code
cd /tmp/
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > microsoft.gpg
sudo install -D -o root -g root -m 644 microsoft.gpg /usr/share/keyrings/microsoft.gpg
sudo apt update
sudo apt install -y apt-transport-https
sudo apt update
sudo apt install -y code

curl https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -o root -g root -m 644 packages.microsoft.gpg /usr/share/keyrings/
sudo sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/vscode stable main" > /etc/apt/sources.list.d/vscode.list'
sudo apt update
sudo apt install -y apt-transport-https
sudo apt update
sudo apt install -y code
$DOTFILES_DIR/vscode/install_vscode_extensions.sh

# Vivaldi
cd /tmp/
VIVALDI_DEB=vivaldi-stable_7.9.3970.59-1_amd64.deb
wget -q https://downloads.vivaldi.com/stable/$VIVALDI_DEB
sudo dpkg -i $VIVALDI_DEB
sudo apt install -y -f

install_terminal_tools

# HackGen
cd /tmp/
HACKGEN_VERSION=v2.10.0
wget https://github.com/yuru7/HackGen/releases/download/${HACKGEN_VERSION}/HackGen_${HACKGEN_VERSION}.zip
unzip HackGen_${HACKGEN_VERSION}.zip
mkdir -p /home/tsutsu/.local/share/fonts/HackGen
mv ./HackGen_${HACKGEN_VERSION}/HackGen*.ttf /home/tsutsu/.local/share/fonts/HackGen/.
sudo fc-cache -fv

# UDEV Gothic
cd /tmp/
UDEVG_VERSION=v2.2.0
wget https://github.com/yuru7/udev-gothic/releases/download/${UDEVG_VERSION}/UDEVGothic_${UDEVG_VERSION}.zip
unzip UDEVGothic_${UDEVG_VERSION}.zip
mkdir -p /home/tsutsu/.local/share/fonts/UDEVGothic
mv ./UDEVGothic_${UDEVG_VERSION}/UDEVGothic*.ttf /home/tsutsu/.local/share/fonts/UDEVGothic/.
sudo fc-cache -fv

# Cascadia Code
cd /tmp/
wget https://github.com/microsoft/cascadia-code/releases/download/v2407.24/CascadiaCode-2407.24.zip
unzip CascadiaCode-2407.24.zip
mkdir -p /home/tsutsu/.local/share/fonts/cascadia
mv ./ttf/Cascadia*.ttf /home/tsutsu/.local/share/fonts/cascadia/.
sudo fc-cache -fv

install_google_test

# VMware share
sudo mkdir /mnt/hgfs
echo '.host:/ /mnt/hgfs fuse.vmhgfs-fuse allow_other 0 0' | sudo tee -a /etc/fstab

upgrade_packages
