#!/bin/bash

if ! bootvine install; then
    echo "Warning: Failed to enable userspace bootvine!"
    exit 0
fi

if ! bootvine install --initrd mkinitcpio; then
    echo "Warning: Failed to enable system bootvine!"
    exit 0
fi
