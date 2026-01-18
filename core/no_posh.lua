local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Custom right status (like Oh My Posh)
wezterm.on('update-right-status', function(window, pane)
    -- Get current working directory
    local cwd = pane:get_current_working_dir()
    local cwd_name = cwd and cwd.file_path:match('[^/\\]+$') or 'unknown'

    -- Get time
    local time = wezterm.strftime('%H:%M')

    -- Battery info (if available)
    local battery = ''
    for _, b in ipairs(wezterm.battery_info()) do
        battery = string.format('🔋 %.0f%%', b.state_of_charge * 100)
    end

    -- Create status
    local status = wezterm.format({{
        Foreground = {
            Color = '#7aa2f7'
        }
    }, {
        Text = ' ' .. cwd_name
    }, {
        Foreground = {
            Color = '#9ece6a'
        }
    }, {
        Text = ' | ' .. battery
    }, {
        Foreground = {
            Color = '#e0af68'
        }
    }, {
        Text = ' | ' .. time .. ' '
    }})

    window:set_right_status(status)
end)
