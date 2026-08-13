#!/bin/bash
mkdir -p ~/.vnc
echo "kali2026" | vncpasswd -f > ~/.vnc/passwd
chmod 600 ~/.vnc/passwd
vncserver :1 -geometry 1280x800 -depth 24
websockify --web=/usr/share/novnc 6080 localhost:5901 &
echo "Desktop ready on port 6080"
