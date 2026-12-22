#!/bin/sh
export PATH=/usr/bin:/usr/local/bin:/usr/sbin

dpkg-reconfigure wine-stable-amd64 wine-stable-i386 wine-stable
ln /usr/share/applications/org.fcitx.Fcitx5.desktop /etc/xdg/autostart/org.fcitx.Fcitx5.desktop

systemctl --global mask pulseaudio.service pulseaudio.socket
if [ -f /etc/xdg/autostart/pulseaudio.desktop ]; then
    sed -i 's/^Hidden=.*/Hidden=true/' /etc/xdg/autostart/pulseaudio.desktop
    grep -q '^Hidden=' /etc/xdg/autostart/pulseaudio.desktop || echo 'Hidden=true' >> /etc/xdg/autostart/pulseaudio.desktop
fi

systemctl --global enable pipewire.service pipewire.socket
systemctl --global enable pipewire-pulse.service pipewire-pulse.socket
systemctl --global enable wireplumber.service

cp /usr/share/doc/pipewire/examples/ld.so.conf.d/pipewire-jack-*.conf /etc/ld.so.conf.d/
ldconfig
