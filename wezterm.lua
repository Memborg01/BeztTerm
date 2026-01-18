local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- This will hold the configuration.
require('core.ui').apply_to_config(config)
require('core.launch').apply_to_config(config)
require('core.keymaps').apply_to_config(config)
require('core.general').apply_to_config(config)

require('events.startup')
require('events.right_status')
require('events.left_status')

return config
