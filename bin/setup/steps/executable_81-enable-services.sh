#!/bin/bash

enable_service() {
    if ! systemctl list-unit-files "$1" &>/dev/null; then
        echo "$1 not installed, skipping"
        return
    fi
    echo "Enabling $1"
    if ! sudo systemctl enable --now "$1"; then
        echo "Error: Failed to enable $1!"
    fi
}

sudo systemctl daemon-reload # Pick up services copied to /etc

enable_service "bluetooth.service"
enable_service "x3d-cache-mode.service"

if getent group docker >/dev/null && ! id -nG "$USER" | grep -qw docker; then
    echo "Adding $USER to the docker group"
    sudo usermod -aG docker "$USER"
fi
