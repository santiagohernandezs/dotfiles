-- Hyprland Lua Configuration (Noctalia)

-- Load Environment Variables
require("modules.env")

-- Load Monitors
require("modules.monitors")

-- Load Programs
require("modules.programs")

-- Load Autostart
require("modules.autostart")

-- Load Look and Feel (Appearance, Animations, Layouts, Misc)
require("modules.appearance")

-- Load Input and Devices
require("modules.input")

-- Load Keybindings
require("modules.keybindings")

-- Load Window and Workspace Rules
require("modules.rules")

-- Optional generated colors (if present)
pcall(require, "colors")

-- For Noctalia Color templates
require("noctalia").apply_theme()
