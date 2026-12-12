#!/bin/bash
set -e

echo "Installing dependencies..."
sudo dnf install -y git kitty waybar swaybg neovim fuzzel

echo "Backing up existing configs..."
mkdir -p ~/.config_backup
for dir in mango kitty nvim waybar; do
    [ -d ~/.config/$dir ] && cp -r ~/.config/$dir ~/.config_backup/
done

echo "Installing MangoWM dotfiles..."
mkdir -p ~/.config ~/Pictures/wallpapers

# Copy MangoWM config (supports both stowed and flat folder layouts)
if [ -d "mango/.config/mango" ]; then
    cp -r mango/.config/mango ~/.config/
elif [ -d ".config/mango" ]; then
    cp -r .config/mango ~/.config/
fi

# Copy Kitty, Neovim, Waybar, and Wallpaper
cp -r .config/{kitty,nvim,waybar,fuzzel} ~/.config/
cp wallpapers/good.png ~/Pictures/wallpapers/good.png

# Update hardcoded username path in MangoWM config to match the new user's home folder
sed -i "s|/home/jamoliddin/MangoWM/good.png|$HOME/Pictures/wallpapers/good.png|g" ~/.config/mango/config.conf

echo "Done! Log out and select MangoWM to load your rice."
