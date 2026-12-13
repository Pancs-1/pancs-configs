------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/BasicMonitors/
hl.monitor({
    output   = "",
    mode     = "1600x900@60",
    position = "auto",
    scale    = "auto",
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "auto",
    scale = "auto",
    mirror = "eDP-1"  -- <--- This enables mirroring
})
