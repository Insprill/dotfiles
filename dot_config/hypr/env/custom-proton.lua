-- Proton-GE / Proton-CachyOS Features

-- Allow Proton games to properly interact with Discord
hl.env("PROTON_DISCORD_BRIDGE", "1")

-- Enable FSR 3.1 -> FSR 4 upgrade.
hl.env("PROTON_FSR4_UPGRADE", "1")

-- Use PipeWire directly instead of PipeWire-Pulse in Proton GE.
hl.env("PROTON_ENABLE_PIPEWIRE", 1)
