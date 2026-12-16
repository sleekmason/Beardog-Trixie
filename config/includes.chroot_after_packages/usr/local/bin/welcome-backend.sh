#!/bin/bash
# Welcome script for Beardog made by sleekmason 2-24-22

full_fs=$(df ~ | tail -1 | awk '{print $1;}')  # find partition
fs=$(basename "$full_fs")
if grep -q "$fs" /proc/partitions; then
/usr/local/bin/installed-session &&
  yad --title "Welcome!" --window-icon=/usr/share/icons/ld-icons/paw-color.png \
--width=428 --height=412 --center --escape-ok --undecorated --skip-taskbar \
--button=" Begin"!/usr/share/icons/gnome/22x22/places/debian-swirl.png!:"x-terminal-emulator -T 'Customization' -e 'sudo xentry -i'" \
--button=" Exit!application-exit:0" \
--show-uri --uri-color='#5fafd7' \
--text-info --justify=left --wrap < /usr/share/lilidog/welcome.txt --fontname="JetBrains Mono Regular 10" \
sed -i '/welcome-backend.sh &/d' ~/.config/openbox/autostart; if ! grep hypervisor /proc/cpuinfo ; then sed -i '/vmrestore.*/d' ~/.config/openbox/autostart; fi; exit
else
/usr/local/bin/live-session &&
  yad --title "Welcome!" --window-icon=/usr/share/icons/ld-icons/paw-color.png \
--width=428 --height=394 --center --escape-ok --undecorated --skip-taskbar \
--button="gtk-ok:0" \
--show-uri --uri-color='#5fafd7' \
--text-info --justify=left --wrap < /usr/share/lilidog/welcome2.txt --fontname="JetBrains Mono Regular 10" \
sed -i '/welcome-backend.sh &/d' ~/.config/openbox/autostart; exit
fi
