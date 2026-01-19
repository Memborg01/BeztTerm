local wezterm = require("wezterm")
local colors = require("utils.colors")
local theme = colors.get_colors("Catppuccin Mocha")

wezterm.on("update-status", function(window, pane)
  -- "Wed Mar 3 08:14"
  -- local date = wezterm.strftime '%a %b %-d %H:%M '

  local SOLID_LEFT_ARROW = ""
  local ARROW_FOREGROUND = {
    Foreground = {
      Color = theme.fg,
    },
  }
  local prefix = ""

  if window:leader_is_active() then
    prefix = "   " .. utf8.char(0x1f525) .. "  " -- ocean wave
    SOLID_LEFT_ARROW = utf8.char(0xe0b2)
  end

  if window:active_tab():tab_id() ~= 0 then
    ARROW_FOREGROUND = {
      Foreground = {
        Color = theme.bg,
      },
    }
  end

  window:set_left_status(wezterm.format({
    {
      Background = {
        Color = "#8E0D4F",
      },
    },
    {
      Text = prefix,
    },
    ARROW_FOREGROUND,
    {
      Text = SOLID_LEFT_ARROW,
    },
  }))
end)
