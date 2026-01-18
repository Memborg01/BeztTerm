local wezterm = require('wezterm')

local module = {}

-- Get current scheme colors
function module.get_scheme_colors(scheme_name)
  scheme_name = scheme_name or 'Tokyo Night'
  return wezterm.color.get_builtin_schemes()[scheme_name]
end

-- Named color accessors for easier use
function module.get_colors(scheme_name)
  local scheme = module.get_scheme_colors(scheme_name)

  return {
    bg = scheme.background,
    fg = scheme.foreground,
    sel_bg = scheme.selection_bg,
    sel_fg = scheme.selection_fg,

    -- ANSI
    black = scheme.ansi[1],
    red = scheme.ansi[2],
    green = scheme.ansi[3],
    yellow = scheme.ansi[4],
    blue = scheme.ansi[5],
    magenta = scheme.ansi[6],
    cyan = scheme.ansi[7],
    white = scheme.ansi[8],

    -- Brights
    bright_black = scheme.brights[1],
    bright_red = scheme.brights[2],
    bright_green = scheme.brights[3],
    bright_yellow = scheme.brights[4],
    bright_blue = scheme.brights[5],
    bright_magenta = scheme.brights[6],
    bright_cyan = scheme.brights[7],
    bright_white = scheme.brights[8],
  }
end

return module
