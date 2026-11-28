#!/bin/bash

# Windows is set to use UTC in init.reg, so the hardware clock should be UTC.
# This reverts older versions of this script, which set it to local time.
if [[ "$(timedatectl show -p LocalRTC --value)" == "yes" ]]; then
    echo "Setting hardware clock to UTC"
    if ! timedatectl set-local-rtc 0; then
        echo "Error: Failed to set hardware clock to UTC!"
        exit 1
    fi
fi
