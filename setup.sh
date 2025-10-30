#!/bin/bash

# Sway-Fedora Ultimate Setup Script
# Author: Your configuration
# Version: 1.0

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Unicode symbols
CHECK="✓"
CROSS="✗"
ARROW="➜"
STAR="★"
PACKAGE="📦"
FOLDER="📁"
TOOLS="🔧"
ROCKET="🚀"
WARNING="⚠️"

# ASCII Art Banner
show_banner() {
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
    echo -e "${PURPLE}${BOLD}    Version 1.0 - Tiling Window Manager Configuration${NC}"
    echo ""
}

# Animated progress bar
progress_bar() {
    local duration=$1
    local width=50
    local progress=0

    while [ $progress -le $width ]; do
        printf "\r${BLUE}["
        for ((i=0; i<$progress; i++)); do printf "█"; done
        for ((i=$progress; i<$width; i++)); do printf "░"; done
        printf "]${NC} %d%%" $((progress * 100 / width))
        progress=$((progress + 1))
        sleep $(echo "scale=3; $duration/$width" | bc)
    done
    printf "\n"
}

# Spinning loader
spinner() {
    local pid=$1
    local delay=0.1
    local spinstr='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'

    while ps -p $pid > /dev/null 2>&1; do
        local temp=${spinstr#?}
        printf " [%c]  " "$spinstr"
        local spinstr=$temp${spinstr%"$temp"}
        sleep $delay
        printf "\b\b\b\b\b\b"
    done
    printf "    \b\b\b\b"
}

# Print functions
print_status() {
    echo -e "${GREEN}${BOLD}[${CHECK}]${NC} $1"
}

print_error() {
    echo -e "${RED}${BOLD}[${CROSS}]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}${BOLD}[${WARNING}]${NC} $1"
}

print_info() {
    echo -e "${BLUE}${BOLD}[i]${NC} $1"
}

print_step() {
    echo ""
    echo -e "${CYAN}${BOLD}${ARROW} $1${NC}"
    echo -e "${CYAN}══════════════════════════════════════════${NC}"
}

# Check system
check_system() {
    print_step "System Check"

    # Check OS
    if grep -q "Fedora" /etc/os-release; then
        local version=$(grep VERSION_ID /etc/os-release | cut -d= -f2)
        print_status "Fedora Linux $version detected"
    else
        print_error "This script is designed for Fedora Linux"
        echo -e "${YELLOW}Do you want to continue anyway? (y/N)${NC}"
        read -r response
        if [[ ! "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
            exit 1
        fi
    fi

    # Check if running Wayland
    if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
        print_status "Already running Wayland session"
    elif [ "$XDG_SESSION_TYPE" = "x11" ]; then
        print_info "Currently running X11 session"
        print_info "Sway will be available after logout"
    fi

    # Check internet connection
    if ping -c 1 google.com &> /dev/null; then
        print_status "Internet connection available"
    else
        print_error "No internet connection"
        exit 1
    fi
}

# Install packages with progress
install_packages() {
    print_step "Installing Packages ${PACKAGE}"

    local packages=(
        # Core Sway
        "sway" "swaybg" "swayidle" "swaylock-effects" "wlroots"

        # Terminal & Shell
        "kitty" "fish" "zsh"

        # Status Bar
        "waybar"

        # Launchers
        "rofi-wayland" "wofi"

        # Notifications
        "dunst" "mako"

        # Utilities
        "grim" "slurp" "wl-clipboard" "brightnessctl"
        "wf-recorder" "light" "playerctl"

        # File Manager
        "thunar" "ranger"

        # System
        "polkit-gnome" "network-manager-applet" "blueman"
        "pavucontrol" "xdg-desktop-portal-wlr"

        # Fonts
        "fontawesome-fonts" "google-noto-fonts" "terminus-fonts"
        "fira-code-fonts"

        # Additional
        "autotiling-rs" "azote" "swayimg"
    )

    echo -e "${CYAN}Installing ${#packages[@]} packages...${NC}"

    # Create package groups for better organization
    local failed_packages=()
    local installed_count=0

    for package in "${packages[@]}"; do
        echo -n -e "${BLUE}Installing${NC} ${WHITE}$package${NC}..."

        if sudo dnf install -y "$package" &> /dev/null; then
            echo -e " ${GREEN}${CHECK}${NC}"
            ((installed_count++))
        else
            echo -e " ${RED}${CROSS}${NC}"
            failed_packages+=("$package")
        fi
    done

    echo ""
    print_status "Successfully installed $installed_count/${#packages[@]} packages"

    if [ ${#failed_packages[@]} -gt 0 ]; then
        print_warning "Failed to install: ${failed_packages[*]}"
    fi
}

# Backup existing configs
backup_configs() {
    print_step "Backing Up Existing Configurations ${FOLDER}"

    local backup_needed=false
    local configs=("sway" "waybar" "kitty" "dunst" "rofi" "wofi")

    for config in "${configs[@]}"; do
        if [ -d "$HOME/.config/$config" ]; then
            backup_needed=true
            break
        fi
    done

    if [ "$backup_needed" = true ]; then
        local backup_dir="$HOME/sway-backup-$(date +%Y%m%d-%H%M%S)"
        mkdir -p "$backup_dir"

        for config in "${configs[@]}"; do
            if [ -d "$HOME/.config/$config" ]; then
                echo -n -e "  Backing up ${YELLOW}$config${NC}..."
                cp -r "$HOME/.config/$config" "$backup_dir/" 2>/dev/null
                echo -e " ${GREEN}${CHECK}${NC}"
            fi
        done

        print_status "Backup saved to: $backup_dir"
    else
        print_info "No existing configurations found"
    fi
}

# Copy configurations
copy_configs() {
    print_step "Installing Configuration Files ${TOOLS}"

    # Ensure directories exist
    mkdir -p "$HOME/.config"

    # Copy main configs
    echo -e "${CYAN}Copying configuration files...${NC}"

    # Copy with progress indication
    local config_dirs=(".config" "rofi-sway.sh" ".azotebg")

    for item in "${config_dirs[@]}"; do
        if [ -e "$item" ]; then
            echo -n -e "  Installing ${WHITE}$item${NC}..."

            if [ -d "$item" ]; then
                cp -r "$item"/* "$HOME/.config/" 2>/dev/null && echo -e " ${GREEN}${CHECK}${NC}"
            elif [ -f "$item" ]; then
                cp "$item" "$HOME/" 2>/dev/null && echo -e " ${GREEN}${CHECK}${NC}"
                [ -x "$item" ] && chmod +x "$HOME/$(basename $item)"
            fi
        fi
    done

    # Make scripts executable
    echo -n -e "  Setting permissions..."
    find "$HOME/.config" -name "*.sh" -exec chmod +x {} \; 2>/dev/null
    echo -e " ${GREEN}${CHECK}${NC}"

    print_status "Configuration files installed successfully"
}

# Configure environment
setup_environment() {
    print_step "Configuring Environment Variables"

    local shell_rc="$HOME/.bashrc"
    [ -f "$HOME/.zshrc" ] && shell_rc="$HOME/.zshrc"

    # Wayland environment variables
    local vars=(
        "export MOZ_ENABLE_WAYLAND=1"
        "export QT_QPA_PLATFORM=wayland"
        "export XDG_CURRENT_DESKTOP=sway"
        "export XDG_SESSION_TYPE=wayland"
        "export SDL_VIDEODRIVER=wayland"
        "export _JAVA_AWT_WM_NONREPARENTING=1"
    )

    echo -e "${CYAN}Adding environment variables...${NC}"

    if ! grep -q "# Wayland environment" "$shell_rc"; then
        echo "" >> "$shell_rc"
        echo "# Wayland environment variables" >> "$shell_rc"

        for var in "${vars[@]}"; do
            echo "$var" >> "$shell_rc"
            echo -e "  ${GREEN}+${NC} $var"
        done

        print_status "Environment variables added to $(basename $shell_rc)"
    else
        print_info "Environment variables already configured"
    fi
}

# System tweaks
apply_tweaks() {
    print_step "Applying System Tweaks ${STAR}"

    # Enable Wayland for GDM
    if [ -f /etc/gdm/custom.conf ]; then
        echo -n -e "  Enabling Wayland in GDM..."
        sudo sed -i 's/#WaylandEnable=false/WaylandEnable=true/' /etc/gdm/custom.conf 2>/dev/null
        echo -e " ${GREEN}${CHECK}${NC}"
    fi

    # Set default session
    echo -n -e "  Setting Sway as option in display manager..."
    if [ -f /usr/share/wayland-sessions/sway.desktop ]; then
        echo -e " ${GREEN}${CHECK}${NC}"
    else
        echo -e " ${YELLOW}!${NC}"
    fi

    # Configure GTK theme
    echo -n -e "  Setting dark GTK theme..."
    gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark' 2>/dev/null
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' 2>/dev/null
    echo -e " ${GREEN}${CHECK}${NC}"
}

# Show keybindings reference
show_keybindings() {
    cat << EOF

${CYAN}${BOLD}Essential Keybindings:${NC}
╔════════════════════════════════════════════════════════════════╗
║ ${GREEN}Window Management:${NC}                                            ║
║   ${WHITE}Super + Return${NC}      → Open terminal                        ║
║   ${WHITE}Super + C${NC}           → Close window                         ║
║   ${WHITE}Super + Space${NC}       → Toggle floating mode                 ║
║   ${WHITE}Super + F${NC}           → Toggle fullscreen                    ║
║   ${WHITE}Super + Arrow Keys${NC}  → Move focus                           ║
║                                                                ║
║ ${GREEN}Applications:${NC}                                                 ║
║   ${WHITE}Super + D${NC}           → Launch Rofi                          ║
║   ${WHITE}Super + E${NC}           → Open file manager                    ║
║   ${WHITE}Super + Shift + X${NC}   → Lock screen                          ║
║                                                                ║
║ ${GREEN}Workspaces:${NC}                                                   ║
║   ${WHITE}Super + [1-9]${NC}       → Switch workspace                      ║
║   ${WHITE}Super + Shift + [1-9]${NC} → Move window to workspace          ║
║                                                                ║
║ ${GREEN}Screenshots:${NC}                                                  ║
║   ${WHITE}Super + S${NC}           → Select area screenshot                ║
║   ${WHITE}Super + Print${NC}       → Full screenshot                      ║
╚════════════════════════════════════════════════════════════════╝
EOF
}

# Final setup
final_setup() {
    print_step "Final Setup ${ROCKET}"

    echo -e "${CYAN}Performing final configurations...${NC}"

    # Create user directories
    mkdir -p "$HOME/Pictures/Screenshots"
    mkdir -p "$HOME/Pictures/Wallpapers"
    mkdir -p "$HOME/Videos/Recordings"

    print_status "User directories created"

    # Cache fonts
    echo -n -e "  Updating font cache..."
    fc-cache -fv &> /dev/null &
    spinner $!
    echo -e " ${GREEN}${CHECK}${NC}"
}

# Completion message
show_completion() {
    echo ""
    echo -e "${GREEN}${BOLD}"
    cat << "EOF"
    ╔══════════════════════════════════════════════════════════╗
    ║                                                          ║
    ║         ✨ INSTALLATION COMPLETED SUCCESSFULLY! ✨       ║
    ║                                                          ║
    ╚══════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"

    echo -e "${CYAN}${BOLD}Next Steps:${NC}"
    echo -e "  1. ${WHITE}Log out${NC} from your current session"
    echo -e "  2. Select ${WHITE}Sway${NC} from your display manager"
    echo -e "  3. Press ${WHITE}Super+D${NC} to launch applications"
    echo -e "  4. Press ${WHITE}Super+Return${NC} to open terminal"
    echo -e "  5. Run ${WHITE}azote${NC} to set your wallpaper"
    echo ""
    echo -e "${PURPLE}${BOLD}Enjoy your new Sway environment! ${ROCKET}${NC}"
    echo ""
}

# Main execution
main() {
    show_banner

    echo -e "${YELLOW}${BOLD}This script will install and configure Sway Window Manager${NC}"
    echo -e "${YELLOW}Press Enter to continue or Ctrl+C to cancel...${NC}"
    read -r

    check_system
    backup_configs
    install_packages
    copy_configs
    setup_environment
    apply_tweaks
    final_setup
    show_keybindings
    show_completion
}

# Run the script
main "$@"