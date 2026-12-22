-- Noctalia Workspace Rules
hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true, default_name = "code" })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true, default_name = "web" })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true, default_name = "chat" })

-- Noctalia Window & Layer Rules
hl.window_rule({
  match = { class = "dev.noctalia.Noctalia" },
  float = true,
  size = "monitor_w*0.5625 monitor_h*0.85",
})

hl.layer_rule({
  name = "noctalia-no-anim",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
})

hl.layer_rule({
  name = "noctalia-blur",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})

-- Appended Hyprland Window Rules
hl.window_rule({
  name           = "suppress-maximize-events",
  match          = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  name     = "fix-xwayland-drags",
  match    = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },
  no_focus = true,
})

hl.window_rule({
  name  = "move-hyprland-run",
  match = { class = "hyprland-run" },
  move  = "20 monitor_h-120",
  float = true,
})

local init_apps = {
  { name = "com.mitchellh.ghostty", wk = 1 },
  { name = "zen-twilight", wk = 2 },
  { name = "discord-canary", wk = 3 },
}

for _, app in pairs(init_apps) do
  hl.window_rule({
    match = {
      class = "^(" .. app.name .. ")$",
    },
    workspace = app.wk,
    no_initial_focus = true,
  })
end
