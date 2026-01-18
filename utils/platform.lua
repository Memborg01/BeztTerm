local wezterm = require('wezterm')

local module = {}

local function is_found(str, pattern)
    return string.find(str, pattern) ~= nil
end

-- Detect platform
local is_windows = is_found(wezterm.target_triple, 'windows')
local is_linux = is_found(wezterm.target_triple, 'linux')
local is_mac = is_found(wezterm.target_triple, 'darwin')

module.is_windows = is_windows
module.is_linux = is_linux
module.is_mac = is_mac

-- Get home directory
function module.get_home_dir()
    if is_windows then
        return os.getenv('USERPROFILE')
    else
        return os.getenv('HOME')
    end
end

-- Get config directory
function module.get_config_dir()
    if is_windows then
        return os.getenv('USERPROFILE') .. '\\.config\\wezterm'
    else
        return os.getenv('HOME') .. '/.config/wezterm'
    end
end

return module
