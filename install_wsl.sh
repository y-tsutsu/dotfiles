#!/bin/bash

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$DOTFILES_DIR/scripts/install_common.sh"
cd "$HOME"

mkdir $HOME/.config

# 日本語化
sudo apt update
sudo apt upgrade -y
sudo apt install -y task-japanese
sudo dpkg-reconfigure locales
sudo dpkg-reconfigure tzdata
sudo apt install -y man

install_base
install_development_tools
sudo apt install -y gettext-base

install_languages
install_docker
install_terminal_tools
install_google_test

# Windowsのフォントを使用可能に設定
cat << 'EOS' | sudo tee /etc/fonts/local.conf
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
    <dir>/mnt/c/Windows/Fonts</dir>
</fontconfig>
<!-- Created by bash script from https://astherier.com/blog/2021/07/windows11-wsl2-wslg-japanese/ -->
EOS

# Fcitx，Mozc
sudo apt install -y fcitx-mozc
cat << 'EOS' | tee -a ~/.profile
# Added by bash script from https://astherier.com/blog/2021/07/windows11-wsl2-wslg-japanese/
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export DefaultIMModule=fcitx
if [ $SHLVL = 1 ] ; then
  (fcitx-autostart > /dev/null 2>&1 &)
  xset -r 49 > /dev/null 2>&1
fi
# Added by bash script: end
EOS
fcitx-config-gtk3

upgrade_packages
