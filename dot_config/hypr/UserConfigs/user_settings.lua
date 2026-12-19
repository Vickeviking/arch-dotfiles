-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User settings overrides.
--
-- Restored 2026-08-05 from UserConfigs/LegacyConfigs/20260805-200121/UserSettings.conf.
-- The .conf -> Lua migration emitted this file with every setting commented out as
-- a "source reference", so none of it was applied and Hyprland fell back to its
-- built-in defaults (us layout, repeat 25/600, no caps:shift, touchpad scroll 1.0).
-- The commented block below is kept at the bottom for provenance.

hl.config({
  dwindle = {
    preserve_split = true,
  },
})

-- 2026-11-02: Hyprland 0.57 deprecated dwindle.special_scale_factor (was 0.8).
-- Same look via a workspace rule: wide outer gaps on every special workspace.
hl.workspace_rule({
  workspace = "s[true]",
  gaps_out = 120,
})

hl.config({
  master = {
    new_status = "master",
    new_on_top = true,
    mfact = 0.5,
  },
})

hl.config({
  general = {
    resize_on_border = true,
    layout = "dwindle",
  },
})

hl.config({
  input = {
    kb_layout = "se",
    kb_variant = "",
    kb_model = "",
    -- NOT "caps:shift". keyd already does this at the evdev level
    -- (/etc/keyd/default.conf: `capslock = leftshift`, applied to all devices).
    -- Setting it here too remaps Caps Lock to Shift twice and latches Shift
    -- down: clicks become shift-clicks (selecting text instead of placing the
    -- cursor) and arrow keys select instead of moving.
    -- The old UserSettings.conf predates keyd being installed (2025-11-02).
    kb_options = "",
    kb_rules = "",
    repeat_rate = 50,
    repeat_delay = 300,
    sensitivity = 0, -- mouse sensitivity
    numlock_by_default = true,
    left_handed = false,
    follow_mouse = 1,
    float_switch_override_focus = false,
    touchpad = {
      disable_while_typing = true,
      natural_scroll = true,
      clickfinger_behavior = false,
      middle_button_emulation = false,
      tap_to_click = true,
      drag_lock = false,
      scroll_factor = 0.2,
    },
    touchdevice = {
      enabled = true,
    },
    tablet = {
      transform = 0,
      left_handed = 0,
    },
  },
})

hl.config({
  gestures = {
    workspace_swipe_distance = 500,
    workspace_swipe_invert = true,
    workspace_swipe_min_speed_to_force = 30,
    workspace_swipe_cancel_ratio = 0.5,
    workspace_swipe_create_new = true,
    workspace_swipe_forever = true,
  },
})

hl.config({
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    -- vrr 0 = disable, 1 = always on, 2 = on at fullscreen
    -- Left at 0 (framework default), not the old 2: see the note at the bottom.
    vrr = 0,
    mouse_move_enables_dpms = true,
    enable_swallow = false,
    swallow_regex = "^(kitty)$",
    -- Old config had false. That blocks activation requests, which is what
    -- waybar's wlr/taskbar sends when you click a window in the bar.
    focus_on_activate = true,
    initial_workspace_tracking = 0,
    middle_click_paste = false,
    enable_anr_dialog = true, -- Application not Responding (ANR)
    anr_missed_pings = 15,    -- ANR threshold, default 1 is too low
    -- hyprlock has segfaulted on resume from suspend (11/10, 21/10); this lets
    -- hyprlock-guard start a new one that takes over the lock.
    allow_session_lock_restore = true,
  },
})

hl.config({
  debug = {
    vfr = true,
  },
})

hl.config({
  binds = {
    workspace_back_and_forth = true,
    allow_workspace_cycles = true,
    pass_mouse_when_bound = false,
  },
})

-- Could help when scaling and not pixelating
hl.config({
  xwayland = {
    enabled = true,
    force_zero_scaling = true,
  },
})

hl.config({
  render = {
    -- Old config had 1. Left at 0 (framework default): see the note at the bottom.
    direct_scanout = 0,
    -- 2026-11-02: default 1 switched the Samsung S27B80T (HDMI-A-1) to HDR /
    -- wide gamut whenever mpv went fullscreen. The HDMI link stays 8-bit
    -- (XRGB8888), so the picture turned red and Hyprland warned "wide color
    -- gamut is enabled but the display is not in 10-bit mode". 0 = stay SDR.
    cm_auto_hdr = 0,
  },
})

hl.config({
  cursor = {
    sync_gsettings_theme = true,
    -- Old config had 1 (force software cursors). Left at 2 = auto: see the note
    -- at the bottom.
    no_hardware_cursors = 2,
    enable_hyprcursor = true,
    warp_on_change_workspace = 2,
    no_warps = true,
  },
})

-- NOTE (2026-08-05): three values from the old UserSettings.conf are deliberately
-- NOT restored, because restoring them broke mouse clicking on this machine:
--   render:direct_scanout       1 -> 0
--   cursor:no_hardware_cursors  1 -> 2 (auto)
--   misc:vrr                    2 -> 0
-- direct_scanout bypasses compositing for fullscreen surfaces; combined with
-- forced software cursors the drawn cursor desyncs from the real pointer, so
-- clicks land somewhere other than where the cursor appears. These three were
-- tuned for an older Hyprland; 0.56's defaults are the safer baseline. Re-enable
-- one at a time if you ever want to retest them.

-- Source reference from UserSettings.conf (hyprlang), as emitted by the migration:
-- dwindle {
-- preserve_split = true
-- special_scale_factor = 0.8
-- }
-- master {
-- new_status = master
-- new_on_top = 1
-- mfact = 0.5
-- }
-- general {
-- resize_on_border = true
-- layout = dwindle
-- }
-- input {
-- kb_layout = se
-- kb_variant =
-- kb_model =
-- kb_options = caps:shift
-- kb_rules =
-- repeat_rate = 50
-- repeat_delay = 300
-- sensitivity = 0 #mouse sensitivity
-- numlock_by_default = true
-- left_handed = false
-- follow_mouse = 1
-- float_switch_override_focus = false
-- touchpad {
-- disable_while_typing = true
-- natural_scroll = true
-- clickfinger_behavior = false
-- middle_button_emulation = false
-- tap-to-click = true
-- drag_lock = false
-- scroll_factor = 0.2
-- }
-- touchdevice {
-- enabled = true
-- }
-- tablet {
-- transform = 0
-- left_handed = 0
-- }
-- }
-- gestures {
-- workspace_swipe_distance = 500
-- workspace_swipe_invert = true
-- workspace_swipe_min_speed_to_force = 30
-- workspace_swipe_cancel_ratio = 0.5
-- workspace_swipe_create_new = true
-- workspace_swipe_forever = true
-- }
-- misc {
-- disable_hyprland_logo = true
-- disable_splash_rendering = true
-- vrr = 2
-- mouse_move_enables_dpms = true
-- enable_swallow = off
-- swallow_regex = ^(kitty)$
-- focus_on_activate = false
-- initial_workspace_tracking = 0
-- middle_click_paste = false
-- enable_anr_dialog = true    # Application not Responding (ANR)
-- anr_missed_pings = 15       # ANR Threshold default 1 is too low
-- }
-- debug {
-- vfr = true
-- }
-- binds {
-- workspace_back_and_forth = true
-- allow_workspace_cycles = true
-- pass_mouse_when_bound = false
-- }
-- xwayland {
-- enabled = true
-- force_zero_scaling = true
-- }
-- render {
-- direct_scanout = 1
-- }
-- cursor {
-- sync_gsettings_theme = true
-- no_hardware_cursors = 1
-- enable_hyprcursor = true
-- warp_on_change_workspace = 2
-- no_warps = true
-- }

-- 2026-12-19 (Viktor): med en extern skärm inkopplad hamnar plats 6–9 i varje
-- grupp (Allmänt 6–9, Skola 16–19, Kod 26–29, Media 36–39) på den externa
-- skärmen, och plats 1–5 och 10 på laptopens panel. Utan extern skärm ligger
-- allt på panelen som vanligt.
-- Inga skärmnamn: panelen är den som heter eDP*/LVDS*/DSI*, och den externa är
-- vilken annan påslagen skärm som helst. Samma kod gäller därför för alla
-- externa skärmar och på båda maskinerna (eDP-1 eller eDP-2, HDMI, USB-C/DP).
do
  local function is_panel(m)
    local n = m.name or ""
    return n:match("^eDP") or n:match("^LVDS") or n:match("^DSI")
  end

  local function screens()
    local panel, ext
    for _, m in ipairs(hl.get_monitors() or {}) do
      if m.enabled ~= false and not m.is_mirror then
        if is_panel(m) then panel = panel or m else ext = ext or m end
      end
    end
    return panel, ext
  end

  local function target(id)
    local panel, ext = screens()
    if not (panel and ext) or not id or id < 1 then return nil end
    local slot = (id - 1) % 10 + 1
    if slot >= 6 and slot <= 9 then return ext end
    return panel
  end

  local function place(ws)
    if not ws or ws.special or not ws.id or ws.id < 1 then return end
    local t = target(ws.id)
    if t and ws.monitor and ws.monitor.name ~= t.name then
      hl.dispatch(hl.dsp.workspace.move({ workspace = ws.id, monitor = t.name }))
    end
  end

  local function place_all()
    for _, ws in ipairs(hl.get_workspaces() or {}) do place(ws) end
  end

  -- En nyss inkopplad skärm är inte alltid klar direkt, så vänta lite.
  local function place_all_soon()
    hl.timer(place_all, { timeout = 600, type = "oneshot" })
  end

  hl.on("workspace.created", function(ws) place(ws) end)
  hl.on("monitor.added", place_all_soon)
  hl.on("hyprland.start", place_all_soon)
  hl.on("config.reloaded", place_all_soon)
end
