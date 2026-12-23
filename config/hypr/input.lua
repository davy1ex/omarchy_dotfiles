-- Keep only your personal input overrides here. Uncommented settings below
-- replace Omarchy's defaults.

-- Keyboard layout and options.
-- See https://wiki.hypr.land/Configuring/Basics/Variables/#input
hl.config({
  input = {
    -- RU/EN switch by CapsLock
    kb_layout = "us,ru",
    kb_options = "grp:caps_toggle",

    -- Use a specific keyboard variant if needed (e.g. intl for international keyboards).
    -- kb_variant = "intl",

    -- Change speed of keyboard repeat.
    repeat_rate = 40,
    repeat_delay = 250,

    -- Start with numlock on by default.
    numlock_by_default = true,

    -- Increase sensitivity for mouse/trackpad (default: 0).
    sensitivity = 0.45,

    -- Use adaptive acceleration for a more responsive pointer.
    accel_profile = "adaptive",

    touchpad = {
      -- Use natural (inverse) scrolling.
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner.
      clickfinger_behavior = true,

      -- Control the speed of your scrolling.
      scroll_factor = 0.4,

      -- Ignore accidental touchpad input while typing.
      disable_while_typing = true,
    },
  },
})

-- ELAN exposes separate Touchpad and Mouse nodes; keep both on the same curve.
local elan_accel_profile = "custom 1.0 0.000 0.030 0.060 0.100 0.200 0.450 1.000 2.000 3.800 6.600 10.500 15.000 20.000"
hl.device({
  name = "ELAN067F:00 04F3:3209 Touchpad",
  accel_profile = elan_accel_profile,
})
hl.device({
  name = "ELAN067F:00 04F3:3209 Mouse",
  accel_profile = elan_accel_profile,
})

-- Speed up TrackPoint scrolling without changing the mouse or touchpad.
hl.device({
  name = "TPPS/2 Elan TrackPoint",
  scroll_factor = 2.0,
})

-- App-specific touchpad scroll speeds.
-- o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
-- o.window("com.mitchellh.ghostty", { scroll_touchpad = 0.2 })

-- Enable touchpad gestures for changing workspaces.
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
-- Replace Omarchy's release-to-switch gestures with Hyprland's 1:1 workspace swipe.
-- Omaniri replaces Omarchy's complete gesture set while its toggle is on.
-- Keep this personal workspace swipe when Omaniri is off, and leave the
-- original Omarchy gestures registered for Omaniri to replace when enabled.
local state_home = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")
local omaniri_toggle = io.open(state_home .. "/omarchy/toggles/hypr/omaniri.lua", "r")
local omaniri_enabled = omaniri_toggle ~= nil
if omaniri_toggle then omaniri_toggle:close() end

if not omaniri_enabled then
  hl.gesture({ fingers = 3, direction = "left", action = "unset" })
  hl.gesture({ fingers = 3, direction = "right", action = "unset" })
  hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
end

-- Enable touchpad gestures for moving focus (helpful on scrolling layout).
-- hl.gesture({ fingers = 3, direction = "left", action = function() hl.dispatch(hl.dsp.focus({ direction = "l" })) end })
-- hl.gesture({ fingers = 3, direction = "right", action = function() hl.dispatch(hl.dsp.focus({ direction = "r" })) end })

-- Hold Ctrl+Alt and pinch with two fingers to zoom the screen around the cursor.
hl.gesture({
  fingers = 2,
  direction = "pinch",
  mods = "CTRL ALT",
  action = "cursor_zoom",
  zoom_level = 1,
  mode = "live",
})
