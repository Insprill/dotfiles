#!/bin/bash

echo "Copying /etc files"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
failed=false

copy_file() {
    local src="$1"
    local dest="$2"
    local mode="${3:-644}"
    if sudo test -f "$dest" && ! sudo test -L "$dest"; then
        if sudo cmp -s "$src" "$dest"; then
            echo "'$dest' is up to date"
            return
        fi
        # Don't silently overwrite changes made on the system
        sudo diff --color=always -u "$dest" "$src"
        read -p "Overwrite '$dest' with the changes above? [y/N] " -n 1 -r; echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo "Skipping '$dest'"
            return
        fi
    fi
    echo "Copying file '$dest'"
    sudo rm -f "$dest" # Replaces old symlinks
    if ! sudo install -Dm "$mode" "$src" "$dest"; then
        echo "Error: Failed to copy '$dest'!"
        failed=true
    fi
}

copy_etc_file() {
    copy_file "$SRC/etc/$1" "/etc/$1" "$2"
}

# greetd
copy_etc_file "pam.d/greetd"
copy_etc_file "greetd/config.toml"

# Modprobe
copy_etc_file "modprobe.d/nvidia.conf"

# Modules
copy_etc_file "modules-load.d/ntsync.conf"

# Polkit rules
copy_etc_file "polkit-1/rules.d/10-power-management.rules"

# Security
copy_etc_file "security/limits.conf"

# Sysctl
copy_etc_file "sysctl.d/99-fs.conf"

# Systemd Services
copy_etc_file "systemd/system/x3d-cache-mode.service"

# Sudo (a broken file locks you out of sudo)
if sudo visudo -cf "$SRC/etc/sudoers.d/20-insults"; then
    copy_etc_file "sudoers.d/20-insults" 440
else
    echo "Error: sudoers.d/20-insults is invalid!"
    failed=true
fi

# Udev rules
copy_etc_file "udev/rules.d/60-ioschedulers.rules"
copy_etc_file "udev/rules.d/99-8bitdo-xinput.rules"

# Noctalia Greeter (not etc but close enough)
if [ -d /var/lib/noctalia-greeter ]; then
    copy_file "$SRC/varlib/noctalia-greeter/greeter.toml" "/var/lib/noctalia-greeter/greeter.toml"
fi

if "$failed"; then
    exit 1
fi

exit 0
