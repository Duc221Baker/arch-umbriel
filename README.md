## Install arch
**Connect internet first**  
**Install**  
curl -fLO https://raw.githubusercontent.com/Duc221Baker/arch-umbriel/refs/heads/main/arch-install.sh  
bash arch-install.sh  
arch-chroot /mnt  
**Set root password**  
passwd  
**Block nvidia**  
curl -fLO https://raw.githubusercontent.com/Duc221Baker/arch-umbriel/refs/heads/main/root-block-nvidia.sh  
bash root-block-nvidia.sh  
rm root-block-nvidia.sh  
exit  
umount -R /mnt  
reboot  

## Connect wifi
nmcli device wifi connect *SSID* password *PASSWORD*  
nmcli connection modify *SSID* connection.autoconnect yes  

## Configure user
useradd -m *username*  
passwd *username*  
usermod -aG wheel *username*  
sudo EDITOR=nano visudo  
**Uncomment** *%wheel ALL=(ALL:ALL) ALL*  
**Logout and login with regular user**  
## Configure system
sudo pacman -Syu  
git clone https://github.com/Duc221Baker/arch-umbriel  
git clone https://github.com/Duc221Baker/umbriel-config  
chmod +x ~/arch-umbriel/*.sh  
cd arch-umbriel  
./install-yay.sh  
./keyd.sh  
./intel-gpu.sh  
./disable-hibernate.sh  
./cache-ram.sh  
./zram.sh  
sudo reboot  
## Gnome-keyring
cd ~/arch-umbriel  
./install-gnome-keyring.sh  
sudo reboot  
## Install & Configure Noctalia Greeter Umbriel Fonts Audio
cd ~/arch-umbriel  
./install-noctalia-umbriel-greeter.sh  
cp ~/umbriel-config/*.toml ~/.config/umbriel/  
./setup-pipewire-audio.sh  
./install-fonts.sh  
sudo reboot  
## Install & Configure apps
cd ~/arch-umbriel  
./xdg-portal.sh  
./install-cloud-flare-warp.sh  
./install-apps.sh  
./util.sh  
sudo reboot  
## Install apps flatpak
cd ~/arch-umbriel  
./install-apps-flatpak.sh  
