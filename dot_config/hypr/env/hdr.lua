-- Required for Wine Wayland to detect HDR on Hyprland with auto HDR enabled.
-- https://github.com/GloriousEggroll/proton-ge-custom#hdr
-- Hyprland has quirks:prefer_hdr, but that breaks SDR in Brave.
hl.env("PROTON_ENABLE_HDR", "1")
