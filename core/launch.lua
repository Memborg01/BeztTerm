local wezterm = require('wezterm')
local platform = require('utils.platform')

local module = {}

function module.apply_to_config(config)
  if platform.is_windows then
    config.default_prog = { 'powershell', '-NoLogo' }   -- Added -NoProfile

    config.launch_menu = { {
      label = 'PowerShell 7 (With Profile)',
      args = { 'pwsh', '-NoLogo' }     -- Keep one with profile for testing
    }, {
      label = 'Windows PowerShell',
      args = { 'powershell', '-NoLogo', '-NoProfile' }
    }, {
      label = 'Git Bash',
      args = { 'C:\\Program Files\\Git\\bin\\bash.exe', '-i', '-l' }
    }, {
      label = 'Command Prompt',
      args = { 'cmd' }
    }, {
      label = 'Nushell',
      args = { 'nu.exe' }
    } }
  elseif platform.is_mac then
    config.default_prog = { '/bin/zsh', '-l' }

    config.launch_menu = { {
      label = 'Zsh',
      args = { '/bin/zsh', '-l' }
    }, {
      label = 'Bash',
      args = { '/bin/bash', '-l' }
    }, {
      label = 'Fish',
      args = { '/opt/homebrew/bin/fish', '-l' }
    } }
  elseif platform.is_linux then
    config.default_prog = { '/bin/bash', '-l' }

    config.launch_menu = { {
      label = 'Bash',
      args = { '/bin/bash', '-l' }
    }, {
      label = 'Zsh',
      args = { '/bin/zsh', '-l' }
    }, {
      label = 'Fish',
      args = { '/usr/bin/fish', '-l' }
    } }
  end
end

return module
