local wezterm = require 'wezterm'
local act = wezterm.action

local module = {}

function module.apply_to_config(config)
  -- tmux
  config.leader = {
    key = "a",
    mods = "CTRL",
    timeout_milliseconds = 2000
  }

  config.keys = {
    -- Pane management
    {
      key = 'd',
      mods = 'LEADER',
      action = act.SplitHorizontal { domain = 'CurrentPaneDomain' },
    },
    {
      key = 'D',
      mods = 'LEADER|SHIFT',
      action = act.SplitVertical { domain = 'CurrentPaneDomain' },
    },
    {
      key = 'w',
      mods = 'LEADER',
      action = act.CloseCurrentPane { confirm = false },
    },
    {
      key = 'x',
      mods = 'LEADER',
      action = act.CloseCurrentPane { confirm = false },
    },
    {
      key = 'z',
      mods = 'LEADER',
      action = act.TogglePaneZoomState,
    },

    -- Navigate panes
    {
      key = 'h',
      mods = 'LEADER',
      action = act.ActivatePaneDirection 'Left',
    },
    {
      key = 'l',
      mods = 'LEADER',
      action = act.ActivatePaneDirection 'Right',
    },
    {
      key = 'k',
      mods = 'LEADER',
      action = act.ActivatePaneDirection 'Up',
    },
    {
      key = 'j',
      mods = 'LEADER',
      action = act.ActivatePaneDirection 'Down',
    },

    -- Resize panes
    {
      key = 'H',
      mods = 'LEADER|SHIFT',
      action = act.AdjustPaneSize { 'Left', 5 },
    },
    {
      key = 'L',
      mods = 'LEADER|SHIFT',
      action = act.AdjustPaneSize { 'Right', 5 },
    },
    {
      key = 'K',
      mods = 'LEADER|SHIFT',
      action = act.AdjustPaneSize { 'Up', 5 },
    },
    {
      key = 'J',
      mods = 'LEADER|SHIFT',
      action = act.AdjustPaneSize { 'Down', 5 },
    },

    -- Tab management
    {
      key = 'c',
      mods = 'LEADER',
      action = act.SpawnTab 'CurrentPaneDomain',
    },
    {
      key = 'n',
      mods = 'LEADER',
      action = act.ActivateTabRelative(1),
    },
    {
      key = 'p',
      mods = 'LEADER',
      action = act.ActivateTabRelative(-1),
    },
    {
      key = 'C',
      mods = 'LEADER|SHIFT',
      action = act.CloseCurrentTab { confirm = true },
    },

    -- Launchers
    {
      key = 'l',
      mods = 'CTRL|SHIFT',
      action = act.ShowLauncher,
    },
    {
      key = 'p',
      mods = 'CTRL|SHIFT',
      action = act.ActivateCommandPalette,
    },

    -- Fullscreen
    {
      key = 'F11',
      action = act.ToggleFullScreen,
    },

    -- Font size
    {
      key = '+',
      mods = 'CTRL|SHIFT',
      action = act.IncreaseFontSize,
    },
    {
      key = '_',
      mods = 'CTRL|SHIFT',
      action = act.DecreaseFontSize,
    },
    {
      key = '0',
      mods = 'CTRL',
      action = act.ResetFontSize,
    },

    -- Reload configuration
    {
      key = 'r',
      mods = 'LEADER',
      action = act.ReloadConfiguration,
    },
  }

  for i = 0, 9 do
    -- leader + number to activate tab
    table.insert(config.keys, {
      key = tostring(i),
      mods = "LEADER",
      action = act.ActivateTab(i)
    })
  end

  -- Mouse bindings
  config.mouse_bindings = {
    -- Right click paste
    {
      event = { Down = { streak = 1, button = 'Right' } },
      mods = 'NONE',
      action = act.PasteFrom 'Clipboard',
    },

    -- Ctrl+click to open hyperlinks
    {
      event = { Up = { streak = 1, button = 'Left' } },
      mods = 'CTRL',
      action = act.OpenLinkAtMouseCursor,
    },
  }
end

return module
