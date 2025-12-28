local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.color_scheme = "Tokyo Night"
config.font = wezterm.font "MesloLGS Nerd Font Mono"
config.font_size = 13.0
config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE"
config.use_fancy_tab_bar = false

return config
