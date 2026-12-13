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

-- Wayland gives both Brave tiles the same window origin. Publish only the
-- visible pane rectangles to the optional unpacked Night Sky extension.
-- It reads this private resource from its worker, never from a web page.
local sky = os.getenv("HOME") .. "/.local/share/brave-night-sky/"
local installed = io.open(sky .. "backdrop.css", "r")
if installed then
  installed:close()
  local path = sky .. "tiles.json"
  local previous, watch
  local function sync_tiles()
    local rows = {}
    for _, win in ipairs(hl.get_windows()) do
      local discord = win.class:match("^brave%-discord%.com__") or win.class:match("^chrome%-discord%.com__")
      local mon = win.monitor
      if (discord or win.class == "brave-browser") and mon and win.workspace and
          win.workspace.visible and win.mapped and not win.hidden then
        rows[#rows + 1] = string.format(
          '{"discord":%s,"active":%s,"x":%.2f,"y":%.2f,"width":%.2f,"height":%.2f,"screenWidth":%.2f,"screenHeight":%.2f,"scale":%.4f}',
          tostring(discord ~= nil), tostring(win.active), win.at.x - mon.position.x,
          win.at.y - mon.position.y, win.size.x, win.size.y, mon.width / mon.scale, mon.height / mon.scale, mon.scale)
      end
    end
    -- A resize can leave focus unchanged. Only track it while a browser is visible.
    if watch and watch:is_enabled() ~= (#rows > 0) then watch:set_enabled(#rows > 0) end
    local data = "[" .. table.concat(rows, ",") .. "]"
    if data == previous then return end
    local file = io.open(path .. ".tmp", "w")
    if not file then return end
    local written = file:write(data)
    if file:close() and written and os.rename(path .. ".tmp", path) then previous = data end
  end
  hl.on("config.unload", function() os.remove(path) end)
  watch = hl.timer(sync_tiles, { type = "repeat", timeout = 250 })
  for _, event in ipairs({ "config.reloaded", "workspace.active", "window.active", "window.open", "window.close" }) do
    hl.on(event, sync_tiles)
  end
end
