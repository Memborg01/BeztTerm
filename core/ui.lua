local wezterm = require 'wezterm'
local platform = require 'utils.platform'

local target_theme = 'Catppuccin Mocha'
local colors = require 'utils.colors'
local scheme = colors.get_scheme_colors(target_theme)
local theme = colors.get_colors(target_theme)

local module = {}

function module.apply_to_config(config)
  -- SETTINGS
  config.max_fps = 144
  config.animation_fps = 30

  config.initial_cols = 120
  config.initial_rows = 28

  -- WINDOW LOOK
  config.window_background_opacity = 0.90
  config.window_decorations = "RESIZE"
  config.window_close_confirmation = 'NeverPrompt'
  config.skip_close_confirmation_for_processes_named = {}

  config.window_padding = {
    left = 10,
    right = 10,
    top = 10,
    bottom = 10
  }

  -- Platform-specific appearance
  if platform.is_windows then
    config.window_background_opacity = 0.60
    config.win32_system_backdrop = 'Acrylic'
  elseif platform.is_mac then
    config.window_background_opacity = 0.95
    config.macos_window_background_blur = 20
  end

  -- COLOR SETUP
  config.color_scheme = target_theme

  -- FONT
  config.font = wezterm.font("JetBrainsMono NF Thin", {
    weight = "Bold"
  })
  config.font_size = 12
  config.line_height = 1.2

  -- CURSOR
  config.default_cursor_style = "BlinkingUnderline"
  config.cursor_blink_rate = 500
  -- config.cursor_blink_ease_in = 'Constant'
  -- config.cursor_blink_ease_out = 'Constant'

  -- TAB BAR
  config.use_fancy_tab_bar = false
  config.hide_tab_bar_if_only_one_tab = false
  config.tab_max_width = 32
  config.tab_bar_at_bottom = false
  config.tab_and_split_indices_are_zero_based = true

  -- color
  -- Custom tab bar styling
  config.colors = {
    tab_bar = {
      background = theme.bg,
      active_tab = {
        bg_color = theme.fg,
        fg_color = theme.bg,
        intensity = 'Bold',
      },
      inactive_tab = {
        bg_color = theme.black,
        fg_color = theme.white,
      },
      inactive_tab_hover = {
        bg_color = theme.bg,
        fg_color = theme.cyan,
      },
      new_tab = {
        bg_color = theme.bg,
        fg_color = theme.blue,
      },
      new_tab_hover = {
        bg_color = theme.bg,
        fg_color = theme.cyan,
      },
    },
  }
  -- Custom tab title formatting
  wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
    local pane = tab.active_pane
    local title = pane.title

    -- Process icons
    local process_icons = {
      ['nvim'] = 'N',
      ['vim'] = ' ',
      ['pwsh'] = 'PWSH',
      ['powershell'] = 'PWSH',
      ['bash'] = '$',
      ['zsh'] = ' ',
      ['fish'] = ' ',
      ['git'] = ' ',
      ['node'] = ' ',
      ['python'] = ' ',
      ['cargo'] = ' ',
      ['docker'] = ' ',
    }

    local process_name = pane.foreground_process_name
    local process = process_name and process_name:match('([^/\\]+)%.exe$')
        or process_name and process_name:match('([^/\\]+)$')
        or 'unknown'

    local icon = process_icons[process:lower()] or ' '

    -- Shorten title if needed
    if #title > max_width - 6 then
      title = title:sub(1, max_width - 9) .. '...'
    end

    return {
      { Text = ' ' .. icon .. ' ' .. title .. ' ' },
    }
  end)
end

return module
