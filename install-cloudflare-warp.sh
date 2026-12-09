#!/bin/bash

set -e

yay -S cloudflare-warp-bin

sudo systemctl enable warp-svc.service

systemctl --user enable warp-taskbar

echo "Success."
