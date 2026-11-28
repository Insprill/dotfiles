#!/bin/bash

# Find the EFI partition the same way the Limine tools do
ESP_PATH=$(source /usr/lib/limine/limine-common-functions && load_config && echo "$ESP_PATH")
if [ -z "$ESP_PATH" ]; then
    echo "Error: Failed to find the EFI partition!"
    exit 1
fi
CONFIG_FILE="$ESP_PATH/limine.conf"

# Read more at https://github.com/limine-bootloader/limine/blob/trunk/CONFIG.md
OPTIONS="timeout: 3
default_entry: 2
remember_last_entry: yes
hash_mismatch_panic: no
interface_branding:
term_palette: 1e1e2e;f38ba8;a6e3a1;f9e2af;89b4fa;f5c2e7;94e2d5;cdd6f4
term_palette_bright: 585b70;f38ba8;a6e3a1;f9e2af;89b4fa;f5c2e7;94e2d5;cdd6f4
term_background: 1e1e2e
term_foreground: cdd6f4
term_background_bright: 585b70
term_foreground_bright: cdd6f4"

echo "Applying Limine options"
current=$(sudo cat "$CONFIG_FILE" 2>/dev/null)
updated="$current"
# Options are set above the first entry (lines starting with /), entries are left untouched
while IFS= read -r option; do
    key="${option%%:*}"
    if sed '/^\//q' <<< "$updated" | grep -q "^$key:"; then
        updated=$(sed "0,/^\//s|^$key:.*|$option|" <<< "$updated")
    elif grep -q '^/' <<< "$updated"; then
        updated=$(sed -e "0,/^\//{/^\//i $option" -e '}' <<< "$updated")
    else
        updated="${updated:+$updated$'\n'}$option"
    fi
done <<< "$OPTIONS"

if [ "$current" == "$updated" ]; then
    echo "Limine options are already up to date"
else
    diff --color=always -u <(echo "$current") <(echo "$updated")
    if ! printf '%s\n' "$updated" | sudo tee "$CONFIG_FILE" > /dev/null; then
        echo "Error: Failed to apply Limine options!"
        exit 1
    fi
fi

read -p "Scan for other operating systems to add to Limine? [y/N] " -n 1 -r; echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Adding other operating systems to Limine. Follow the instructions."
    if ! sudo limine-scan; then
        echo "Warning: Failed to add other operating systems to Limine!"
    fi
fi

# Also adds Linux to Limine through limine-mkinitcpio
echo "Updating Limine"
if ! sudo limine-update; then
    echo "Error: Failed to update Limine!"
    exit 1
fi
