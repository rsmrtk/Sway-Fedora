#!/bin/bash

# Sway-Fedora Installation Script

set -e

echo "==========================================="
echo "     Sway-Fedora Installation Script      "
echo "==========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

# Check if running on Fedora
if ! grep -q "Fedora" /etc/os-release; then
    print_error "This script is designed for Fedora Linux"
    exit 1
fi

# Install packages
print_status "Installing required packages..."
packages=$(cat packages.txt | grep -v '^#' | grep -v '^$' | tr '\n' ' ')

sudo dnf install -y $packages

if [ $? -eq 0 ]; then
    print_status "Packages installed successfully"
else
    print_error "Failed to install some packages"
    exit 1
fi

# Create backup of existing configs
if [ -d ~/.config/sway ] || [ -d ~/.config/waybar ]; then
    print_warning "Existing configuration found. Creating backup..."
    backup_dir=~/sway-backup-$(date +%Y%m%d-%H%M%S)
    mkdir -p $backup_dir

    [ -d ~/.config/sway ] && cp -r ~/.config/sway $backup_dir/
    [ -d ~/.config/waybar ] && cp -r ~/.config/waybar $backup_dir/
    [ -d ~/.config/kitty ] && cp -r ~/.config/kitty $backup_dir/
    [ -d ~/.config/dunst ] && cp -r ~/.config/dunst $backup_dir/
    [ -d ~/.config/rofi ] && cp -r ~/.config/rofi $backup_dir/
    [ -d ~/.config/wofi ] && cp -r ~/.config/wofi $backup_dir/

    print_status "Backup created in: $backup_dir"
fi

# Copy configuration files
print_status "Copying configuration files..."

# Create directories if they don't exist
mkdir -p ~/.config

# Copy all config directories
cp -r .config/* ~/.config/

# Copy scripts
[ -f rofi-sway.sh ] && cp rofi-sway.sh ~/ && chmod +x ~/rofi-sway.sh
[ -f .azotebg ] && cp .azotebg ~/

# Make scripts executable
chmod +x ~/.config/scripts/*.sh 2>/dev/null || true
chmod +x ~/.config/sway/scripts/*.sh 2>/dev/null || true

print_status "Configuration files copied"

# Detect monitors
print_status "Detecting monitors..."
echo ""
echo "Available monitors:"
swaymsg -t get_outputs 2>/dev/null || echo "Sway not running. Please check monitor names after starting Sway."
echo ""

print_warning "Please edit ~/.config/sway/config to adjust monitor settings (lines 7-9)"
echo ""

# Set up environment variables
print_status "Setting up environment variables..."

# Add Wayland environment variables to .bashrc if not present
if ! grep -q "MOZ_ENABLE_WAYLAND" ~/.bashrc; then
    echo "" >> ~/.bashrc
    echo "# Wayland environment variables" >> ~/.bashrc
    echo "export MOZ_ENABLE_WAYLAND=1" >> ~/.bashrc
    echo "export QT_QPA_PLATFORM=wayland" >> ~/.bashrc
    echo "export XDG_CURRENT_DESKTOP=sway" >> ~/.bashrc
    print_status "Environment variables added to .bashrc"
fi

# Install fonts
print_warning "Installing recommended fonts..."
sudo dnf install -y fontawesome-fonts google-noto-fonts terminus-fonts

echo ""
echo "==========================================="
echo "         Installation Complete!            "
echo "==========================================="
echo ""
echo "Next steps:"
echo "1. Review and adjust monitor configuration in ~/.config/sway/config"
echo "2. Log out and select 'Sway' from your display manager"
echo "3. Press Super+D to launch applications"
echo "4. Press Super+Return to open terminal"
echo "5. Run 'azote' to set your wallpaper"
echo ""
echo "For keybindings reference, see README.md"
echo ""
print_status "Enjoy your new Sway setup!"