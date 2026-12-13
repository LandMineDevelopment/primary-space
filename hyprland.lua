-- Primary Space visual overrides for Omarchy's Lua-based Hyprland config.
local active_border_color = "#ffcc66"
local inactive_border_color = "#404040"
local shadow_color = "rgba(00000066)"

-- Omarchy's glassy dock and bar load after the theme and also set blur.
-- Reapply just the wallpaper treatment after toggles, leaving their enabled
-- state alone (e.g. when software rendering or reduced motion turns it off).
local backdrop = {
  size = 3,
  passes = 2,
  contrast = 1.0,
  brightness = 0.60,
  vibrancy = 0.35,
  vibrancy_darkness = 0.35,
  noise = 0,
  ignore_opacity = true,
}

hl.on("config.reloaded", function()
  hl.config({ decoration = { blur = backdrop } })
end)

hl.config({
  general = {
    gaps_in = 3,
    gaps_out = 1,
    border_size = 2,
    resize_on_border = true,

    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  decoration = {
    rounding = 10,
    active_opacity = 0.98,
    inactive_opacity = 0.90,
    fullscreen_opacity = 1.0,

    shadow = {
      enabled = true,
      range = 16,
      render_power = 3,
      color = shadow_color,
      color_inactive = shadow_color,
    },

    blur = { enabled = true },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})
