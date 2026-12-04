#!/bin/sh
# Uso (como el usuario monitor, sin sudo): sh parque-auto-browser.sh <número de sala>
SALA="$1"
[ -n "$SALA" ] || { echo "Uso: $0 <número de sala>"; exit 1; }
URL="https://odoo.parquejardinmendoza.com/anunciador/$SALA"

mkdir -p ~/.config/autostart/ ~/.local/bin/

# Espera a que la pantalla responda (hasta unos 5 minutos) y recién ahí abre Firefox
tee ~/.local/bin/anunciador.sh > /dev/null << 'EOF'
#!/bin/sh
i=0
while [ $i -lt 60 ] && ! wget -q --tries=1 --timeout=5 -O /dev/null "$1"; do
    sleep 5
    i=$((i + 1))
done
exec firefox --kiosk "$1"
EOF
chmod +x ~/.local/bin/anunciador.sh

tee ~/.config/autostart/firefox-url.desktop > /dev/null << EOF
[Desktop Entry]
Type=Application
Exec=$HOME/.local/bin/anunciador.sh $URL
Hidden=false
NoDisplay=false
X-MATE-Autostart-enabled=true
Name=Firefox Starter
EOF

# Modificar usuario (monitor)
sudo groupadd -r autologin
sudo gpasswd -a monitor autologin
sudo sed -i '/^\[Seat:\*\]/,/^\[/ s/^#autologin-user=.*/autologin-user=monitor/' /etc/lightdm/lightdm.conf
sudo sed -i '/^\[Seat:\*\]/,/^\[/ s/^#autologin-user-timeout=.*/autologin-user-timeout=0/' /etc/lightdm/lightdm.conf
