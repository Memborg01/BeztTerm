local wezterm = require 'wezterm'

wezterm.on("gui-startup", function(cmd)
  local tab, pane, window = wezterm.mux.spawn_window(cmd or {})

  -- Check if gui_window is available
  local gui_win = window:gui_window()
  if not gui_win then
    wezterm.log_error('gui_window not available')
    return
  end

  -- Get screen info
  local screens = wezterm.gui.screens()
  if not screens or not screens.active then
    wezterm.log_error('Screen info not available')
    return
  end

  local screen = screens.active

  -- Set size (60% of screen)
  local window_width = math.floor(screen.width * 0.98)
  local window_height = math.floor(screen.height * 0.9)

  gui_win:set_inner_size(window_width, window_height)

  -- Center the window
  local x = math.floor((screen.width - window_width) / 2)
  local y = math.floor((screen.height - window_height) / 2) - 40

  gui_win:set_position(x, y)

  wezterm.log_info('Window positioned at ' .. x .. ',' .. y .. ' with size ' .. window_width .. 'x' .. window_height)

  -- Set window size (in pixels)
  -- local screen = wezterm.gui.screens().active
  -- local width = screen.width
  -- local height = screen.height
  -- local window = wezterm.mux.spawn_window({
  -- Spawn a window centered on the active screen
  -- position = {
  -- x = (screen.width - window.width) / 2,
  -- y = (screen.height - window.height) / 2,
  -- origin = 'ActiveScreen'
  -- }
  -- })
  -- window:set_inner_size(width, height)
end)
