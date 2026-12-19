-- raion // netrunner: WezTerm config for the Windows side of raion-wsl.
--
-- WezTerm runs on Windows, so it can't read this file from the Nix store.
-- Put this one line in C:\Users\<you>\.wezterm.lua so the real config stays
-- in this repo:
--
--   return dofile("\\\\wsl.localhost\\NixOS\\home\\hik\\raion-nixos\\windows\\wezterm.lua")
--
-- (Or just copy this file there.) Edits here apply the next time WezTerm
-- starts, or right away with Ctrl+Shift+R.

local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- ---------------------------------------------------------------- palette
-- Neon on near-black violet. Magenta and cyan carry the look; yellow and
-- green are kept for warnings and success so they still read as signals.
local c = {
  void = "#0d0221",
  night = "#160631",
  deep = "#1f0a45",
  grid = "#2b1260",
  text = "#e4e1ff",
  dim = "#8a7fc0",
  magenta = "#ff2a6d",
  pink = "#ff6ec7",
  cyan = "#05d9e8",
  ice = "#a5f6ff",
  yellow = "#f9f002",
  green = "#00ff9f",
  violet = "#9d6bff",
}

config.colors = {
  foreground = c.text,
  background = c.void,
  cursor_bg = c.cyan,
  cursor_fg = c.void,
  cursor_border = c.cyan,
  selection_bg = c.magenta,
  selection_fg = c.void,
  scrollbar_thumb = c.grid,
  split = c.magenta,
  visual_bell = "#3a0a2a",
  compose_cursor = c.yellow,

  ansi = { "#1a1033", c.magenta, c.green, c.yellow, c.violet, c.pink, c.cyan, "#c5c3e8" },
  brights = { "#4b3a80", "#ff5c8a", "#5cffbe", "#fffb7d", "#b89cff", "#ff9ad9", c.ice, "#ffffff" },

  tab_bar = {
    background = "rgba(13, 2, 33, 0.6)",
    inactive_tab_edge = c.grid,
  },
}

-- ---------------------------------------------------------------- window
-- Background: your raion wallpaper (the rainy neon street), pre-blurred and
-- darkened into wallpapers/terminal-bg.jpg so text stays readable, under a
-- violet veil. If the image can't be found (say you copied only this file),
-- it falls back to a gradient behind frosted acrylic glass.
local function exists(path)
  local f = io.open(path, "rb")
  if f then f:close() return true end
  return false
end

-- WezTerm's Lua has no `debug` library, so look in the two places the image can be:
local candidates = {
  wezterm.config_dir .. "/terminal-bg.jpg",                                    -- copied next to .wezterm.lua
  "\\\\wsl.localhost\\NixOS\\home\\hik\\raion-nixos\\wallpapers\\terminal-bg.jpg",  -- straight from the repo in WSL
}
local bg_image
for _, path in ipairs(candidates) do
  if exists(path) then bg_image = path break end
end

if bg_image then
  config.background = {
    {
      source = { File = bg_image },
      width = "Cover",
      height = "Cover",
      horizontal_align = "Center",
      vertical_align = "Middle",
      hsb = { brightness = 0.9, saturation = 1.0, hue = 1.0 },
    },
    -- The veil: raise opacity to calm the image down, lower it to see more city.
    { source = { Color = c.void }, width = "100%", height = "100%", opacity = 0.5 },
  }
else
  config.window_background_gradient = {
    orientation = { Linear = { angle = -35.0 } },
    colors = { "#12032d", c.void, "#071433", "#1a0533" },
    interpolation = "CatmullRom",
    blend = "Oklab",
    noise = 48,
  }
  config.window_background_opacity = 0.90
  config.win32_system_backdrop = "Acrylic"
end

config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.integrated_title_button_style = "Windows"
config.integrated_title_button_color = c.cyan
config.window_padding = { left = 14, right = 14, top = 10, bottom = 6 }
config.initial_cols = 160
config.initial_rows = 44
config.inactive_pane_hsb = { saturation = 0.7, brightness = 0.6 }
config.visual_bell = {
  fade_in_function = "EaseIn",
  fade_in_duration_ms = 60,
  fade_out_function = "EaseOut",
  fade_out_duration_ms = 180,
}
config.audible_bell = "Disabled"

-- ---------------------------------------------------------------- text
-- WezTerm's bundled JetBrains Mono (Nerd Font symbols are built in). Install
-- Iosevka Nerd Font on Windows and uncomment it below to match theme.nix.
config.font = wezterm.font_with_fallback({
  -- { family = "Iosevka Nerd Font Mono", weight = "Medium" },  -- uncomment once installed on Windows
  "JetBrains Mono",
})
config.font_size = 12.5
config.line_height = 1.08
config.harfbuzz_features = { "calt=1", "liga=1" }
config.default_cursor_style = "BlinkingBar"
config.cursor_blink_rate = 550
config.cursor_blink_ease_in = "EaseOut"
config.cursor_blink_ease_out = "EaseIn"
config.cursor_thickness = "2px"
config.front_end = "WebGpu"
config.max_fps = 120
config.animation_fps = 60

-- ---------------------------------------------------------------- boot into NixOS
-- Find the NixOS distro among WSL's and make it the default, starting in ~.
local nixos
for _, d in ipairs(wezterm.default_wsl_domains()) do
  if d.distribution and d.distribution:lower():find("nixos") then
    d.default_cwd = "~"
    nixos = d
  end
end
config.wsl_domains = wezterm.default_wsl_domains()
if nixos then
  for i, d in ipairs(config.wsl_domains) do
    if d.name == nixos.name then
      config.wsl_domains[i] = nixos
    end
  end
  config.default_domain = nixos.name
end

-- ---------------------------------------------------------------- tab bar
-- Retro tab bar at the top, sharing a row with the window buttons.
-- You live in tmux, so tabs are rare; the bar is mostly a status line.
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.show_new_tab_button_in_tab_bar = false
config.tab_max_width = 32
config.hide_tab_bar_if_only_one_tab = false

local SOLID_RIGHT = wezterm.nerdfonts.pl_left_hard_divider
local SOLID_LEFT = wezterm.nerdfonts.pl_right_hard_divider

wezterm.on("format-tab-title", function(tab, _, _, _, hover, max_width)
  local title = tab.tab_title ~= "" and tab.tab_title or tab.active_pane.title
  title = wezterm.truncate_right(title, max_width - 8)
  local n = string.format("%02d", tab.tab_index + 1)
  local bg, fg = c.night, c.dim
  if tab.is_active then
    bg, fg = c.magenta, c.void
  elseif hover then
    bg, fg = c.deep, c.ice
  end
  return {
    { Background = { Color = "rgba(0,0,0,0)" } }, { Foreground = { Color = bg } }, { Text = SOLID_LEFT },
    { Background = { Color = bg } }, { Foreground = { Color = fg } },
    { Attribute = { Intensity = "Bold" } }, { Text = " " .. n .. " " },
    { Attribute = { Intensity = "Normal" } }, { Text = title .. " " },
    { Background = { Color = "rgba(0,0,0,0)" } }, { Foreground = { Color = bg } }, { Text = SOLID_RIGHT },
  }
end)

-- Left: the raion sigil. Right: the domain you're in and a clock.
wezterm.on("update-status", function(window, pane)
  window:set_left_status(wezterm.format({
    { Background = { Color = c.cyan } }, { Foreground = { Color = c.void } },
    { Attribute = { Intensity = "Bold" } }, { Text = " ◢◤ RAION " },
    { Background = { Color = "rgba(0,0,0,0)" } }, { Foreground = { Color = c.cyan } }, { Text = SOLID_RIGHT .. " " },
  }))

  local domain = pane:get_domain_name():gsub("^WSL:", "")
  window:set_right_status(wezterm.format({
    { Foreground = { Color = c.violet } }, { Text = SOLID_LEFT },
    { Background = { Color = c.violet } }, { Foreground = { Color = c.void } },
    { Text = " " .. wezterm.nerdfonts.linux_nixos .. " " .. domain .. " " },
    { Foreground = { Color = c.magenta } }, { Text = SOLID_LEFT },
    { Background = { Color = c.magenta } }, { Foreground = { Color = c.void } },
    { Attribute = { Intensity = "Bold" } }, { Text = " " .. wezterm.strftime("%a %H:%M") .. " " },
  }))
end)

-- ---------------------------------------------------------------- misc
config.scrollback_lines = 20000
config.enable_scroll_bar = false
config.window_close_confirmation = "NeverPrompt"
config.check_for_updates = false
-- Let tmux own Ctrl+B and the usual chords; WezTerm keeps only its defaults.

return config
