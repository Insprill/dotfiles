#!/bin/bash

echo "Rebuilding initramfs"
if ! sudo limine-mkinitcpio; then
    echo "Error: Failed to rebuild initramfs!"
    exit 1
fi
