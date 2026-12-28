# My Linux Configurations

## Installation
Symlinks are setup with `stow`
Install `stow` first
<module> can be any of the directories inside the repe

```sh
git clone https://poxel6/dotConfig
cd dotConfig
stow <module>
```
#### Requirements

```sh
sudo pacman -Syu \
base-devel tmux ncdu jq git-delta \
grub grub-btrfs intel-ucode snap-pac snapper \
emacs neovim \
go rustup fasm gf2 \
man-db man-pages \
pacman-contrib\
fd fastfetch ripgrep eza fzf stow tokei bat cliphist \
wf-recorder btop imv gvfs-mtp nemo ly awww swaync swayosd \
nwg-look pastel network-manager-applet \
starship keyd \
--noconfirm
```

Gaming
```sh
sudo pacman -Syu \
fuse3 ntfs-3g \
mesa vulkan-headers vulkan-mesa-layers vulkan-radeon \
lib32-gamemode lib32-mangohud lib32-vulkan-radeon \
mangohud gamemode gamescope cpupower \
schedtool scx-scheds scx-tools \
--noconfirm
```

```sh
sudo pacman -Syu \
pipewire \
pipewire-pulse \
wireplumber \
mpv \
mpv-mpris \
--noconfirm
```

Hyprland
```sh
sudo pacman -S \
hyprcursor \
hypridle \
hyprland \
hyprlock \
hyprshade \
hyprpolkitagent \
xdg-desktop-portal-hyprland \
waybar \
rofi-wayland \
--noconfirm
```


AUR
```sh
yay -S \
grimblast-git \
heroic-games-launcher-bin ludusavi-bin \
vkd3d-proton-bin dxvk-bin \
--noconfirm
```


Walker
```sh
walker
elephant-bitwarden-bin
elephant-calc-bin
elephant-clipboard-bin
elephant-desktopapplications-bin
elephant-files-bin
elephant-providerlist-bin
elephant-runner-bin
elephant-symbols-bin
```

### CPU Sched stuff
commands I used for cpu scheduler with scx
```sh
sudo echo "SCX_SCHEDULER=scx_lavd" >> /etc/default/scx
sudo systemctl enable --now scx_loader.service
addedthese to /etc/sudoers.d/scx
pox ALL=(root) NOPASSWD: /usr/bin/scx_lavd
pox ALL=(root) NOPASSWD: /usr/bin/scx_bpfland
pox ALL=(root) NOPASSWD: /usr/bin/pkill

add to /etc/default/cpupower
governor='performance'
sudo systemctl enable --now cpupower.service
```

### Snapper stuff
/etc/snapper/configs/root
these 👇️ into this 👆️
```sh
NUMBER_CLEANUP="yes"
NUMBER_LIMIT="10-15"
NUMBER_LIMIT_IMPORTANT="3"

TIMELINE_CREATE="yes"
TIMELINE_CLEANUP="yes"

TIMELINE_LIMIT_HOURLY="12"
TIMELINE_LIMIT_DAILY="7"
TIMELINE_LIMIT_WEEKLY="0"
TIMELINE_LIMIT_MONTHLY="1"
TIMELINE_LIMIT_QUARTERLY="0"
TIMELINE_LIMIT_YEARLY="0"

SPACE_LIMIT="8G"
FREE_LIMIT="20G"

sudo snapper setup-quota
sudo systemctl enable --now snapper-timeline.timer
sudo systemctl enable --now snapper-cleanup.timer
```

### fstab and hard driver stuff
```sh
# Games — NTFS --- /dev/sdb1
UUID=3C6C87BC6C876F86  /mnt/games   ntfs-3g  uid=1000,gid=1000,umask=022,nofail  0  0

# Videos — NTFS --- /dev/sdc1
UUID=1749CCA77E6B666A  /mnt/videos  ntfs-3g  uid=1000,gid=1000,umask=022,nofail  0  0
sudo mount -a # for testing
```
### TTY FONT -- put these into /etc/vsconsole.conf

```sh
# /etc/vconsole.conf
KEYMAP=us
FONT=ter-v22n
sudo pacman -S terminus-font
sudo mkinitcpio -P
```

### grub stuff 

```ini
/etc/default/grub
GRUB_BACKGROUND="/home/conch/Pictures/Wallpapers/lion_galaxy_purple.jpg"
GRUB_FONT=/boot/grub/fonts/dejavu20.pf2

GRUB_GFXMODE=1920x1080x32
GRUB_DISABLE_SUBMENU=y
```

```sh
sudo grub-mkfont -s 24 -o /boot/grub/fonts/liberation.pf2 /usr/share/fonts/liberation/LiberationMono-Regular.ttf
sudo grub-mkconfig -o /boot/grub/grub.cfg
```
