#!/bin/bash

set -e

sudo pacman -S --needed pipewire-pulse rtkit

systemctl --user enable --now pipewire-pulse

echo "Success."
