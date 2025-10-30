# Sway Configuration for Fedora

A complete Sway window manager configuration with Waybar, optimized for Fedora Linux.

## Features

- **Sway WM**: Tiling Wayland compositor with custom keybindings
- **Waybar**: Customized status bar
- **Application Launchers**: Rofi and Wofi integration
- **Notifications**: Dunst notification daemon
- **Terminal**: Kitty terminal emulator
- **Auto-tiling**: Automatic window tiling with autotiling-rs
- **Screenshots**: Grim + Slurp for screenshots
- **Screen Recording**: wf-recorder support
- **Dual Monitor**: Pre-configured for dual monitor setup (DP-3 and eDP-1)

## Screenshots

### Desktop Overview
- Clean, minimal desktop with Waybar status bar at the top
- Automatic window tiling with gaps between windows
- Dark theme with blue accent colors (#3457D5)
- System information displayed in Waybar (CPU, RAM, network, time)

### Window Tiling
- Automatic spiral tiling with autotiling-rs
- Configurable gaps (default: 3px inner/outer)
- Floating windows support with Super+Space
- Multiple workspace support with visual indicators

### Application Launcher (Rofi)
- Modern dark theme with Catppuccin colors
- Quick application search and launch
- Window switcher and file browser modes
- Customizable with .config/rofi/config.rasi

### Terminal (Kitty)
- Mocha color scheme for comfortable coding
- GPU-accelerated rendering
- Ligature support for programming fonts
- Split panes and tabs support

### Notifications (Dunst)
- Minimal notification design
- Positioned top-right corner
- Progress bars for volume/brightness changes
- Click actions and timeout controls

### Lock Screen (Swaylock-effects)
- Blurred background with clock display
- Blue accent ring (#3385F5)
- Smooth fade-in animation
- Password input with visual feedback

## Demo

To see a demonstration of the installation process without actually installing:

```bash
./demo.sh
```

This will show you how the installer works with colorful ASCII art and progress indicators.

## Installation

### 1. Install required packages

```bash
# Install from packages.txt
sudo dnf install $(cat packages.txt | grep -v '^#' | grep -v '^$')

# Or install manually
sudo dnf install sway swaybg swayidle swaylock-effects waybar \
                 kitty rofi wofi dunst mako grim slurp wl-clipboard \
                 brightnessctl network-manager-applet thunar \
                 autotiling-rs azote polkit-gnome wf-recorder
```

### 2. Copy configuration files

```bash
# Clone this repository
git clone https://github.com/YOUR_USERNAME/Sway-Fedora.git
cd Sway-Fedora

# Copy all config files to your home directory
cp -r .config/* ~/.config/
cp rofi-sway.sh ~/
cp .azotebg ~/

# Make scripts executable
chmod +x ~/rofi-sway.sh
chmod +x ~/.config/scripts/*.sh
chmod +x ~/.config/sway/scripts/*.sh
```

### 3. Adjust monitor configuration

Edit `~/.config/sway/config` lines 7-9 to match your monitor setup:

```bash
# Find your monitor names
swaymsg -t get_outputs

# Edit the config
nano ~/.config/sway/config
```

## Key Bindings

### System Control
- `Super + Return` - Open terminal (Kitty)
- `Super + C` - Close window
- `Super + D` - Launch Rofi
- `Super + M` - Launch Wofi
- `Super + E` - Open file manager (Thunar)
- `Super + Shift + C` - Reload Sway config
- `Super + Shift + X` - Lock screen

### Window Management
- `Super + Space` - Toggle floating mode
- `Super + F` - Toggle fullscreen
- `Super + Shift + S` - Make window sticky
- `Super + Arrow Keys` - Change focus
- `Super + Shift + Arrow Keys` - Move window
- `Super + R` - Resize mode

### Workspaces
- `Super + [1-0]` - Switch to workspace
- `Super + Shift + [1-0]` - Move window to workspace
- `Super + Tab` - Switch to previous workspace
- `Super + Ctrl + Left/Right` - Navigate workspaces

### Screenshots & Recording
- `Super + S` - Screenshot selection to clipboard
- `Super + Print` - Full screenshot (saved and clipboard)
- `Super + Shift + Print` - Screenshot selection (saved and clipboard)
- `Super + V` - Start screen recording
- `Super + BackSpace` - Stop recording

### Media Keys
- `XF86AudioRaiseVolume` - Volume up
- `XF86AudioLowerVolume` - Volume down
- `XF86AudioMute` - Toggle mute
- `XF86MonBrightnessUp` - Brightness up
- `XF86MonBrightnessDown` - Brightness down

### Other
- `Super + O` - Show time notification
- `Super + I` - Show weather notification
- `Super + U` - Remove window borders
- `Super + Y` - Set 2px window borders
- `Super + N` - Toggle Waybar visibility

## Directory Structure

```
.config/
├── sway/           # Main Sway configuration
├── waybar/         # Status bar configuration
├── kitty/          # Terminal configuration
├── dunst/          # Notification daemon config
├── rofi/           # Rofi launcher themes
├── wofi/           # Wofi launcher config
└── scripts/        # Helper scripts
```

## Customization

### Wallpaper
The configuration uses Azote for wallpaper management. Run `azote` to set your wallpaper.

### Gaps and Borders
Edit `~/.config/sway/config` lines 128-131:
```
gaps {
  inner 3
  outer 3
}
```

### Colors
Window border colors are set at line 65 in `~/.config/sway/config`:
```
client.focused "#3457D5" "#3385F5" "#ffffff" "#3385F5"
```

## Troubleshooting

### Screen tearing
Add to `/etc/environment`:
```
WLR_DRM_NO_ATOMIC=1
```

### Applications not using Wayland
Set environment variables:
```bash
export MOZ_ENABLE_WAYLAND=1  # Firefox
export QT_QPA_PLATFORM=wayland
```

### Fonts
Install recommended fonts:
```bash
sudo dnf install fontawesome-fonts google-noto-fonts
```

## License

This configuration is provided as-is for personal use.

## Contributing

Feel free to submit issues and pull requests!