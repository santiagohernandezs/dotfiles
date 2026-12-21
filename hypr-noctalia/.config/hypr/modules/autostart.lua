local programs = require("modules.programs")

hl.on("hyprland.start", function()
  -- Noctalia Shell (bar, launcher, notifications, wallpaper, lockscreen, clipboard)
  hl.exec_cmd("noctalia")

  -- Audio & Input Method
  hl.exec_cmd("fcitx5 -d --replace")
  hl.exec_cmd("easyeffects --hide-window --service-mode")

  -- Apps & VPN
  hl.exec_cmd("mullvad-vpn")
  hl.exec_cmd("mullvad-exclude discord-canary")
  hl.exec_cmd("zen-twilight")
  hl.exec_cmd(programs.terminal)
end)
