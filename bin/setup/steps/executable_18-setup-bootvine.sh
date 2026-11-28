#!/bin/bash

# The package already ships the units and mkinitcpio hook, `bootvine install` would overwrite them
echo "Enabling bootvine"
if ! sudo systemctl enable bootvine.service bootvine-shutdown.service; then
    echo "Warning: Failed to enable bootvine!"
fi

exit 0
