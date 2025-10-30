#!/bin/bash

# Demo script - simulates installation without actually installing anything
# This is for demonstration purposes only

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'
BOLD='\033[1m'

# Clear screen and show banner
clear
echo -e "${CYAN}"
cat << "EOF"
    ╔══════════════════════════════════════════════════════════════════╗
    ║                                                                  ║
    ║   ███████╗██╗    ██╗ █████╗ ██╗   ██╗                          ║
    ║   ██╔════╝██║    ██║██╔══██╗╚██╗ ██╔╝                          ║
    ║   ███████╗██║ █╗ ██║███████║ ╚████╔╝                           ║
    ║   ╚════██║██║███╗██║██╔══██║  ╚██╔╝                            ║
    ║   ███████║╚███╔███╔╝██║  ██║   ██║                             ║
    ║   ╚══════╝ ╚══╝╚══╝ ╚═╝  ╚═╝   ╚═╝                             ║
    ║                                                                  ║
    ║   ███████╗███████╗██████╗  ██████╗ ██████╗  █████╗             ║
    ║   ██╔════╝██╔════╝██╔══██╗██╔═══██╗██╔══██╗██╔══██╗            ║
    ║   █████╗  █████╗  ██║  ██║██║   ██║██████╔╝███████║            ║
    ║   ██╔══╝  ██╔══╝  ██║  ██║██║   ██║██╔══██╗██╔══██║            ║
    ║   ██║     ███████╗██████╔╝╚██████╔╝██║  ██║██║  ██║            ║
    ║   ╚═╝     ╚══════╝╚═════╝  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝            ║
    ║                                                                  ║
    ║              🐧 Ultimate Wayland Setup for Fedora 🐧            ║
    ║                                                                  ║
    ╚══════════════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"
echo -e "${PURPLE}${BOLD}    DEMO MODE - No actual installation${NC}"
echo ""

# Simulate progress
simulate_step() {
    local step_name="$1"
    local items=("$@")
    shift

    echo ""
    echo -e "${CYAN}${BOLD}➜ $step_name${NC}"
    echo -e "${CYAN}══════════════════════════════════════════${NC}"
    sleep 1

    for item in "${items[@]}"; do
        if [[ ! -z "$item" && "$item" != "$step_name" ]]; then
            echo -n -e "  Installing ${WHITE}$item${NC}..."
            sleep 0.3
            echo -e " ${GREEN}✓${NC}"
        fi
    done
}

# Demo system check
echo -e "${CYAN}${BOLD}➜ System Check${NC}"
echo -e "${CYAN}══════════════════════════════════════════${NC}"
sleep 1
echo -e "${GREEN}[✓]${NC} Fedora Linux 42 detected"
sleep 0.5
echo -e "${GREEN}[✓]${NC} Internet connection available"
sleep 0.5
echo -e "${BLUE}[i]${NC} Currently running X11 session"
echo -e "${BLUE}[i]${NC} Sway will be available after logout"
sleep 1

# Demo package installation
packages=(
    "sway" "waybar" "kitty" "rofi-wayland" "wofi"
    "dunst" "grim" "slurp" "wl-clipboard"
    "brightnessctl" "autotiling-rs"
)

simulate_step "Installing Packages 📦" "${packages[@]}"

echo ""
echo -e "${GREEN}[✓]${NC} Successfully installed 11/11 packages"
sleep 1

# Demo config copying
simulate_step "Installing Configuration Files 🔧" \
    "sway config" "waybar config" "kitty config" \
    "dunst config" "scripts"

# Show keybindings
echo ""
echo -e "${CYAN}${BOLD}Essential Keybindings:${NC}"
cat << EOF
╔════════════════════════════════════════════════════════════════╗
║ ${GREEN}Window Management:${NC}                                            ║
║   ${WHITE}Super + Return${NC}      → Open terminal                        ║
║   ${WHITE}Super + C${NC}           → Close window                         ║
║   ${WHITE}Super + Space${NC}       → Toggle floating mode                 ║
║   ${WHITE}Super + F${NC}           → Toggle fullscreen                    ║
║                                                                ║
║ ${GREEN}Applications:${NC}                                                 ║
║   ${WHITE}Super + D${NC}           → Launch Rofi                          ║
║   ${WHITE}Super + E${NC}           → Open file manager                    ║
║                                                                ║
║ ${GREEN}Screenshots:${NC}                                                  ║
║   ${WHITE}Super + S${NC}           → Select area screenshot                ║
╚════════════════════════════════════════════════════════════════╝
EOF

# Final message
echo ""
echo -e "${GREEN}${BOLD}"
cat << "EOF"
    ╔══════════════════════════════════════════════════════════╗
    ║                                                          ║
    ║         ✨ DEMO COMPLETED SUCCESSFULLY! ✨              ║
    ║                                                          ║
    ╚══════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

echo -e "${YELLOW}${BOLD}This was a demo. To actually install, run:${NC}"
echo -e "${WHITE}./setup.sh${NC}"
echo ""