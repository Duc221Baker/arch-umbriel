#!/bin/bash

set -e

sudo pacman -S --needed gnome-keyring libsecret seahorse

systemctl --user enable gnome-keyring-daemon.service

echo "Success. Please reboot to apply changes."
