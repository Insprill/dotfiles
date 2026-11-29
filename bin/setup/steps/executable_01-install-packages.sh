#!/bin/bash

essentials=(
    "alacritty" # Primary terminal
    "ark" # Archive manager for Dolphin
    "bat" # cat on steroids
    "bluez" # Bluetooth
    "bootvine" # Cool startup screen
    "brave-origin-bin" # W browser
    "btrfs-assistant" # BTRFS management
    "btop" # Resource monitor
    "capitaine-cursors" # Cursor
    "chezmoi" # Dotfile management
    "compsize" # View BTRFS compression ratios
    "ddcutil" # Monitor brightness controls
    "devtools" # Required to edit package files with paru
    "dex" # Autostart desktop files
    "dolphin" # File browser
    "downgrade" # Saves your ass when a package update breaks things
    "dust" # du on crack
    "eza" # ls on crack
    "fastfetch" # New neofetch
    "fd" # find on crack
    "ffmpegthumbs" # Video thumbnails for Dolphin
    "fish" # Shell
    "ghostty" # Backup terminal
    "git"
    "git-lfs"
    "gnome-keyring" # Keyring
    "gnome-themes-extra" # Required for Colloid GTK theme
    "go" # Required for Neovim's Go LSP
    "gtk-engine-murrine" # Required for Colloid GTK theme
    "gwenview" # Image viewer
    "hyprland" # Epic compositor
    "hypridle" # Idle daemon for the still epic compositor
    "hyprpicker" # Color picker
    "hyprshutdown" # Graceful shutdown
    "hyprsunset" # Blue light filter
    "grim" # Screenshot util, gets region from slurp (used for ocr)
    "iotop" # Disk monitor
    "jdsimpleautostart" # Easily edit autostart applications
    "jq" # Json processing
    "kde-cli-tools" # Tools for Dolphin (e.g. setting file type associations)
    "kdegraphics-thumbnailers" # Image thumbnails for Dolphin
    "kvantum" # QT6 theme picker
    "kvantum-theme-catppuccin-git" # Catppuccin QT theme
    "kwallet-pam" # Unlock wallet
    "kwalletmanager"
    "luarocks" # Neovim config editing
    "libva-utils" # VA-API debugging
    "localsend" # Epic file sharing between devices
    "monique" # Hyprland monitor settings
    "mpv" # Video player
    "neovim" # Editor
    "neovide" # Editor but Rust
    "nmap" # Network shenanigans
    "noctalia" # The most fucking incredible thing ever (bar + more)
    "noctalia-greeter" # Good looking login screen
    "npm" # Installing Neovim plugins
    "nvtop" # GPU resource monitor (works with AMD, Intel, and Nvidia)
    "nwg-look" # GTK theme picker
    "okular" # PDF viewer/editor
    "omasnap-bin" # GOATed screenshot tool
    "paccache-hook" # Remove cached versions of old/uninstalled packages
    "pacseek" # Util for looking up packages
    "paru" # AUR helper
    "pavucontrol-qt" # Audio settings
    "popsicle" # USB flasher
    "qdirstat" # WizTree for Linux
    "qt6ct" # QT6 theming
    "catppuccin-qt5ct-git" # Catppuccin QT theme (only used for colors)
    "qt6-wayland" # QT6 Wayland support
    "qt5-wayland" # QT5 Wayland support
    "ripgrep" # Grep on cocaine
    "slurp" # Region selector, used with grim
    "starship" # Shell prompt
    "tesseract" # OCR
    "tesseract-data-eng" # OCR data
    "tree-sitter-cli" # Required for Neovim's treesitter
    "ttf-jetbrains-mono-nerd" # Fonts
    "ttf-nerd-fonts-symbols"
    "ttf-nerd-fonts-symbols-mono"
    "vulkan-tools"
    "wl-clipboard" # xclip but wayland
    "xorg-xeyes" # Useful for debugging XWayland issues
    "xorg-xrandr" # Setting the primary monitor for XWayland
    "xdg-desktop-portal-hyprland"
    "xdg-desktop-portal-gtk"
    "yarn" # Installing Neovim plugins
    "yazi" # W terminal file browser
    "yt-dlp" # we do a little trolling
    "zip"
    "zoxide" # cd on crack
    "7zip" # 7z
)
amdgpu=( # Installed automatically if detected. Drivers are installed by chwd
    "amdtop" # GPU resource monitor
    "rocm-smi-lib" # Let btop access GPU info
)
development=(
    "docker"
    "docker-buildx"
    "docker-compose"
    "dotnet-sdk" # C#
    "github-cli" # Easy way to login to GitHub with Git
    "inotify-tools" # Speeds up file watching in Neovim
    "jdk21-graalvm-ee-bin" # Java, required for Neovim's Java LSP
    "jetbrains-toolbox" # IntelliJ/Rider/CLion/Feet
    "lazygit" # Epic git TUI
    "posting" # Terminal API client
    "powershell-bin" # Required for Neovim's PowerShell LSP
    "rustup" # RUUUUST
    "tokei" # Epic line counts
    "visual-studio-code-bin" # Notepad+++
)
gaming=(
    "discord" # 🤓
    "gamemode" # Optimizations for games
    "gamescope" # Valve magic
    "gpu-screen-recorder-ui" # make a guess
    "lact" # GPU monitoring / overclocking
    "mangohud" # Performance overlay
    "steam" # Good guy Valve
    "protontricks"
    "protonup-qt" # GUI for managing Proton versions
    "vulkan-low-latency-layer" # Reduce latency of games (even more than windows!)
    "xone-dkms" # Wired/dongle xbox controller support
    "xpadneo-dkms" # Wireles xbox controller support
)
intelgpu=( # Installed automatically if detected. Drivers are installed by chwd
    "intel-gpu-tools"
)
nvidia=( # Installed automatically if detected. Drivers are installed by chwd
    "nvitop" # GPU resource monitor
)
ime=(
    "fcitx5"
    "fcitx5-configtool"
    "fcitx5-gtk"
    "fcitx5-qt"
    "fcitx5-mozc" # Google's Japanese IME
)
insprill=( # Stuff I use that I doubt anyone else cares about
    "easyeffects" # Microphone effects
    "feishin"
    "electronmail-bin"
    "unityhub"
    "gconf"
    "namcap" # Validating PKGBUILDs
    "vencord-installer-git"
)

groups_list=(
    essentials
    development
    gaming
    ime
    insprill
)

dry_run="${1:-false}"
if "$dry_run"; then
    echo "Running in dry run mode - nothing will actually be installed!"
fi

check_install_method() {
    if pacman -Si "$1" &> /dev/null; then
        echo "pacman"
    else
        echo "yay"
    fi
}

failed_packages=()

install_packages() {
    for pkg in "$@"; do
        install_method=$(check_install_method "$pkg")
        if "$dry_run"; then
            echo "[DRY RUN] Would install $pkg using $install_method."
        else
            echo "Installing $pkg..."
            if pacman -Qi "$pkg" >/dev/null 2>&1; then
                echo "Already installed! Skipping."
            else
                if [ "$install_method" = "pacman" ]; then
                    sudo pacman --noconfirm -S "$pkg" || failed_packages+=("$pkg")
                else
                    yay --devel --sudoloop --useask --cleanafter --removemake --noconfirm -S "$pkg" || failed_packages+=("$pkg")
                fi
            fi
        fi
    done
}

display_choices() {
    echo "Available groups to install:"
    for i in "${!groups_list[@]}"; do
        echo "$((i+1))) ${groups_list[i]}"
    done
}

detect_gpu_groups() {
    local device
    for device in /sys/bus/pci/devices/*; do
        [[ $(< "$device/class") == 0x03* ]] || continue # Display controllers
        case $(< "$device/vendor") in
            0x1002) echo "amdgpu" ;;
            0x8086) echo "intelgpu" ;;
            0x10de) echo "nvidia" ;;
        esac
    done | sort -u
}

list_group_packages() {
    local -n group_ref=$1
    echo "Packages in $1:"
    for pkg in "${group_ref[@]}"; do
        echo "  - $pkg"
    done
}

process_choice() {
    local groups=()
    for choice in "$@"; do
        if [[ ! "$choice" =~ ^[1-9][0-9]*$ ]] || (( choice > ${#groups_list[@]} )); then
            echo "Invalid group '$choice'!"
            exit 1
        fi
        groups+=("${groups_list[choice - 1]}")
    done
    mapfile -t -O "${#groups[@]}" groups < <(detect_gpu_groups)

    for group in "${groups[@]}"; do
        list_group_packages "$group"
    done

    read -p "Proceed with installation? [y/N]: " -n 1 -r; echo
    if [[ "$REPLY" =~ ^[Yy]$ ]]; then
        echo "Updating system..."
        if ! "$dry_run"; then
            sudo pacman -Syu --needed yay --noconfirm # Updates system & ensures yay is installed
            yay -Syu
        fi
        for group in "${groups[@]}"; do
            local -n group_ref=$group
            echo "Installing $group..."
            install_packages "${group_ref[@]}"
        done
    else
        echo "Installation cancelled."
    fi
}

display_choices
read -p "Enter the numbers of the groups you want to install, seperated by spaces: " -r -a input; echo

process_choice "${input[@]}"

if (( ${#failed_packages[@]} > 0 )); then
    echo "Failed to install: ${failed_packages[*]}"
    read -p "Continue setup anyway? [y/N]: " -n 1 -r; echo
    if [[ ! "$REPLY" =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "Installation complete."
