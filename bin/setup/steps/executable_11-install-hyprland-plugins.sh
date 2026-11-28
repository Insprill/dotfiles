#!/bin/bash

PLUGINS_DIR="$HOME/.config/hypr/plugins"
mkdir -p "$PLUGINS_DIR"

# Per-monitor workspaces
SPLIT_MONITOR_DIR="$PLUGINS_DIR/split-monitor-workspaces"
if [ -d "$SPLIT_MONITOR_DIR/.git" ]; then
    echo "Updating split-monitor-workspaces"
    if ! git -C "$SPLIT_MONITOR_DIR" pull; then
        echo "Error: Failed to update split-monitor-workspaces!"
        exit 1
    fi
else
    echo "Installing split-monitor-workspaces"
    if ! git clone https://github.com/zjeffer/split-monitor-workspaces "$SPLIT_MONITOR_DIR"; then
        echo "Error: Failed to clone split-monitor-workspaces!"
        exit 1
    fi
fi
