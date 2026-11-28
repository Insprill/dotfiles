#!/bin/bash

CONFIG_FILE="/etc/mkinitcpio.conf"

if grep -qE '^[^#]*HOOKS=.*[( ](encrypt|resume)[ )]' "$CONFIG_FILE"; then
  echo "Error: HOOKS contain encrypt or resume, which don't work with the systemd hook! Convert them manually or skip this step."
  exit 1
fi

echo "Replacing base and udev mkinitcpio hooks with systemd (if present)"
sudo sed -i '/^[^#]*HOOKS=/ s/\(HOOKS=.*\)base udev\(.*\)/\1systemd\2/' "$CONFIG_FILE"

echo "Replacing keymap and consolefont hooks with sd-vconsole (if present)"
sudo sed -i -E '/^[^#]*HOOKS=.*\bsystemd\b/{/sd-vconsole/!s/ keymap consolefont( |\))/ sd-vconsole\1/}' "$CONFIG_FILE"

echo "Adding sd-bootvine after systemd (if missing)"
sudo sed -i '/^[^#]*HOOKS=/{/sd-bootvine/!s/\bsystemd\b/systemd sd-bootvine/}' "$CONFIG_FILE"

if grep -q "^[^#]*HOOKS=.*systemd sd-bootvine" "$CONFIG_FILE"; then
  echo "Success: HOOKS in $CONFIG_FILE now contain 'systemd sd-bootvine'"
else
  echo "Warning: could not set up 'systemd sd-bootvine' in $CONFIG_FILE!"
fi
