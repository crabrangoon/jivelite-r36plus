#!/bin/bash

# Stop EmulationStation
systemctl stop emulationstation

sleep 2

# Jivelite directory
cd /home/ark/lyrion-r36plus/jivelite

# ArkOS input setup
export SDL_JOYSTICK_ALLOW_BACKGROUND_EVENTS=1

# Start keyboard/gamepad mapper
/opt/inttools/gptokeyb -c "/opt/inttools/keys.gptk" > /dev/null &
gptokeyb_pid=$!

# Start Jivelite
./bin/jivelite

# Clean up mapper after Jivelite exits
kill $gptokeyb_pid

sleep 2

# Return to EmulationStation
/usr/bin/emulationstation/emulationstation.sh &
