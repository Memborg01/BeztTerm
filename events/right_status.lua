local wezterm = require('wezterm')

local module = {}

function module.set_right_status(window, pane)
  local cwd = pane:get_current_working_dir()
  local cwd_name = ''

  if cwd then
    cwd_name = cwd.file_path:match('[^/\\]+$') or cwd.file_path
  end

  local time = wezterm.strftime('%H:%M')

  local battery_status = ''
  for _, b in ipairs(wezterm.battery_info()) do
    local charge = b.state_of_charge * 100
    local icon = charge > 80 and '󰁹'
        or charge > 60 and '󰂀'
        or charge > 40 and '󰁾'
        or charge > 20 and '󰁼'
        or '󰁺'
    battery_status = string.format('%s %.0f%%', icon, charge)
  end

  local status = wezterm.format({
    { Foreground = { Color = '#aa44ff' } },
    { Text = '  ' .. cwd_name },
    { Foreground = { Color = '#aa44ff' } },
    { Text = ' │ ' },
    { Foreground = { Color = '#9ece6a' } },
    { Text = battery_status ~= '' and battery_status or '' },
    { Foreground = { Color = '#565f89' } },
    { Text = battery_status ~= '' and ' │ ' or '' },
    { Foreground = { Color = '#e0af68' } },
    { Text = '󰥔 ' .. time .. '   ' },
  })

  window:set_right_status(status)
end

-- Right status (like Oh My Posh)
wezterm.on('update-right-status', function(window, pane)
  module.set_right_status(window, pane)
end)
