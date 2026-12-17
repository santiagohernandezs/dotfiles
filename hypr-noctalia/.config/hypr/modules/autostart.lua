local programs = require("modules.programs")

hl.on("hyprland.start", function()
  -- Noctalia Shell (bar, launcher, notifications, wallpaper, lockscreen, clipboard)
  hl.exec_cmd("noctalia")

  -- Apps & VPN
  hl.exec_cmd("~/.config/hypr/scripts/start_mullvad.sh")
  hl.exec_cmd("mullvad-exclude discord-canary")
  hl.exec_cmd("zen-twilight")
  hl.exec_cmd(programs.terminal)
end)
