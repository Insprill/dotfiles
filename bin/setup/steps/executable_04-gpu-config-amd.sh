#!/bin/bash

read -p "Do you have an AMD GPU? [y/N] " -n 1 -r; echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Skipping AMD GPU setup"
    exit 0
fi

echo "Adding Kernel module"
if ! grep -q '^MODULES=.*amdgpu' /etc/mkinitcpio.conf; then
    if ! sudo sed -i '/^MODULES=/s/)/ amdgpu)/' /etc/mkinitcpio.conf; then
        echo "Error: Failed to update /etc/mkinitcpio.conf"
        exit 1
    fi
fi
