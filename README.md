# isobu river rice

> black & white minimal rice for arch linux + river

![os](https://img.shields.io/badge/OS-Arch_Linux-1793D1?style=flat&logo=arch-linux)
![wm](https://img.shields.io/badge/WM-River-ffffff?style=flat)
![terminal](https://img.shields.io/badge/Terminal-Kitty-ffffff?style=flat)
![font](https://img.shields.io/badge/Font-Maple_Mono-ffffff?style=flat)
![license](https://img.shields.io/badge/License-MIT-ffffff?style=flat)

---

## 🖥️ Setup

| Component  | Program         |
|------------|-----------------|
| OS         | Arch Linux      |
| WM         | River           |
| Bar        | Eww             |
| Terminal   | Kitty           |
| Launcher   | Bemenu          |
| Editor     | Neovim          |
| Fetch      | Fastfetch       |
| Shell      | Bash            |
| Theme      | Themix (oomox)  |
| Font       | Maple Mono      |
| Wallpaper  | Swaybg          |
| Screenshot | Grim + Slurp    |

---

## 🎨 Colors

| Role       | Hex       | Preview |
|------------|-----------|---------|
| Background | `#0d0d0d` | ![](https://placehold.co/60x20/0d0d0d/0d0d0d) |
| Foreground | `#ffffff` | ![](https://placehold.co/60x20/ffffff/ffffff) |
| Surface    | `#1a1a1a` | ![](https://placehold.co/60x20/1a1a1a/1a1a1a) |
| Accent     | `#ffffff` | ![](https://placehold.co/60x20/ffffff/ffffff) |
| Urgent     | `#ff5555` | ![](https://placehold.co/60x20/ff5555/ff5555) |

---

## 📦 Dependencies
```bash
# core
sudo pacman -S river kitty bemenu grim slurp swaybg fastfetch

# audio
sudo pacman -S pipewire pipewire-pulse pavucontrol

# aur
paru -S rivertile eww-wayland maplemono-nf themix-gui swww

# fastfetch-gif-support
git clone https://github.com/Maybe4a6f7365/fastfetch-gif-support.git
cd fastfetch-gif-support
mkdir build && cd build
cmake ..
make
sudo make install

# editor
sudo pacman -S neovim
```

---

## 🚀 Installation

### 1. Clone the repo
```bash
git clone ttps://github.com/isobuYT/isobu-riverwm-black-white.git ~/dotfilesriver
```

### 2. Create config directories
```bash
mkdir -p ~/.config/{river,eww,kitty,fastfetch,nvim}
mkdir -p ~/Pictures/Screenshots
```

### 3. Copy configs
```bash
cp ~/dotfilesriver/river/init          ~/.config/river/init
cp ~/dotfilesriver/river/wallpaper.sh  ~/.config/river/wallpaper.sh
cp ~/dotfilesriver/kitty/kitty.conf    ~/.config/kitty/kitty.conf
cp ~/dotfilesriver/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
cp ~/dotfilesriver/eww/eww.yuck        ~/.config/eww/eww.yuck
cp ~/dotfilesriver/eww/eww.scss        ~/.config/eww/eww.scss
cp ~/dotfilesriver/eww/cpu_graph.sh    ~/.config/eww/cpu_graph.sh
cp -r ~/dotfilesriver/nvim/            ~/.config/nvim/
```

### 4. Make scripts executable
```bash
chmod +x ~/.config/river/init
chmod +x ~/.config/river/wallpaper.sh
chmod +x ~/.config/eww/cpu_graph.sh
```

### 5. Install GTK theme
```bash
themix-gui
# select isobu-monochrome → Apply
```
```bash
gsettings set org.gnome.desktop.interface gtk-theme 'isobu-monochrome'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
```

### 6. Install font
```bash
paru -S maplemono-nf
fc-cache -fv
```

### 7. Wallpaper auto-rotate

Wallpapers automatically change every **5 minutes** with a fade transition.

Put your wallpapers in:
```bash
mkdir -p ~/.wallpapers
cp ~/dotfilesriver/wallpapers/* ~/.wallpapers/
```

The script `river/wallpaper.sh` picks a random wallpaper every 300 seconds:
```bash
# change interval (in seconds)
sleep 300  # 300 = 5 min, 600 = 10 min, 60 = 1 min
```

Install swww:
```bash
paru -S swww
```### 8. Start river
```bash
river
```

---

## ⌨️ Keybinds

| Key                    | Action              |
|------------------------|---------------------|
| `Super + Enter`        | Open Kitty          |
| `Super + A`            | Open Bemenu         |
| `Super + Q`            | Close window        |
| `Super + F`            | Fullscreen          |
| `Super + Space`        | Toggle float        |
| `Super + 1-9`          | Switch workspace    |
| `Super + Shift + 1-9`  | Move to workspace   |
| `Print`                | Screenshot          |

---

## 📁 Structure
```
dotfilesriver/
├── river/
│   ├── init
│   └── wallpaper.sh
├── eww/
│   ├── eww.yuck
│   ├── eww.scss
│   └── cpu_graph.sh
├── kitty/
│   └── kitty.conf
├── nvim/
│   ├── init.lua
│   └── lua/
├── fastfetch/
│   └── config.jsonc
└── wallpapers/
```

---

## 📸 Screenshots

<p align="center">
  <img src="screenshots/preview.png" width="100%" />
</p>

---

<p align="center">made with 🤍 on arch linux</p>
