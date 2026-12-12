#!/bin/bash
set -e

echo "Installing dependencies..."
sudo dnf install -y git kitty waybar swaybg neovim fuzzel cava tty-clock cmatrix fastfetch curl tar mpv yt-dlp rust cargo

echo "Installing Drift music player..."
git clone "https://github.com" /tmp/drift
cd /tmp/drift
cargo install --path .
cd -
rm -rf /tmp/drift

echo "Installing Iosevka Nerd Font..."
mkdir -p ~/.local/share/fonts
curl -fLo ~/.local/share/fonts/Iosevka.tar.xz "https://github.com"
tar -xf ~/.local/share/fonts/Iosevka.tar.xz -C ~/.local/share/fonts
rm ~/.local/share/fonts/Iosevka.tar.xz
fc-cache -fv

echo "Backing up existing configs..."
mkdir -p ~/.config_backup
for dir in mango kitty nvim waybar fuzzel cava fastfetch drift; do
    [ -d ~/.config/$dir ] && cp -r ~/.config/$dir ~/.config_backup/
done

echo "Installing MangoWM dotfiles..."
mkdir -p ~/.config ~/Pictures/wallpapers

if [ -d "mango/.config/mango" ]; then
    cp -r mango/.config/mango ~/.config/
elif [ -d ".config/mango" ]; then
    cp -r .config/mango ~/.config/
fi

for dir in kitty nvim waybar fuzzel cava fastfetch drift; do
    [ -d ".config/$dir" ] && cp -r ".config/$dir" ~/.config/
done

cp wallpapers/good.png ~/Pictures/wallpapers/good.png
sed -i "s|/home/jamoliddin/MangoWM/good.png|$HOME/Pictures/wallpapers/good.png|g" ~/.config/mango/config.conf

echo "Done! Ensure ~/.cargo/bin is in your PATH to run drift, then log out and select MangoWM."
