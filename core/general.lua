local module = {}

function module.apply_to_config(config)
  -- Scrollback
  config.scrollback_lines = 10000

  -- Hyperlinks
  config.hyperlink_rules = {
    -- HTTP/HTTPS URLs
    {
      regex = '\\b\\w+://[\\w.-]+\\.[a-z]{2,15}\\S*\\b',
      format = '$0',
    },
    -- Implicit HTTP
    {
      regex = '\\b\\w+\\.[a-z]{2,15}\\S*\\b',
      format = 'http://$0',
    },
    -- Email addresses
    {
      regex = '\\b\\w+@[\\w-]+(\\.[\\w-]+)+\\b',
      format = 'mailto:$0',
    },
    -- File paths (Linux/Mac)
    {
      regex = '\\b/[\\w./\\-]+',
      format = 'file://$0',
    },
  }

  -- Bell
  config.audible_bell = 'Disabled'
  config.visual_bell = {
    fade_in_duration_ms = 75,
    fade_out_duration_ms = 75,
    target = 'CursorColor',
  }

  -- Misc
  config.automatically_reload_config = true
  config.check_for_updates = true
  config.show_update_window = true

  -- Term info
  -- config.term = 'wezterm'

  -- Exit behavior
  config.exit_behavior = 'CloseOnCleanExit'
  config.clean_exit_codes = { 0 }
end

return module
