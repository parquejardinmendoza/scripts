#!/bin/sh
# Deshace parque-auto-browser.sh (como el usuario monitor, sin sudo)

rm -f ~/.config/autostart/firefox-url.desktop ~/.local/bin/anunciador.sh

sudo sed -i '/^\[Seat:\*\]/,/^\[/ s/^autologin-user=monitor/#autologin-user=/' /etc/lightdm/lightdm.conf
sudo sed -i '/^\[Seat:\*\]/,/^\[/ s/^autologin-user-timeout=0/#autologin-user-timeout=0/' /etc/lightdm/lightdm.conf
