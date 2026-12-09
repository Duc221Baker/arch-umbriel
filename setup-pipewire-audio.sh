#!/bin/bash

set -e

sudo pacman -S --needed pipewire-pulse rtkit

systemctl --user enable pipewire-pulse

echo "Success."
