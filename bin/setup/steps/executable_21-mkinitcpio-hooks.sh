#!/bin/bash

CONFIG_FILE="/etc/mkinitcpio.conf"

echo "Replacing base and udev mkinitcpio hooks with systemd (if present)"
sudo sed -i '/^[^#]*HOOKS=/ s/\(HOOKS=.*\)base udev\(.*\)/\1systemd\2/' "$CONFIG_FILE"

echo "Adding sd-bootvine after systemd (if missing)"
sudo sed -i '/^[^#]*HOOKS=/{/sd-bootvine/!s/\bsystemd\b/systemd sd-bootvine/}' "$CONFIG_FILE"

if grep -q "^[^#]*HOOKS=.*systemd sd-bootvine" "$CONFIG_FILE"; then
  echo "Success: HOOKS in $CONFIG_FILE now contain 'systemd sd-bootvine'"
else
  echo "Warning: could not set up 'systemd sd-bootvine' in $CONFIG_FILE!"
fi
