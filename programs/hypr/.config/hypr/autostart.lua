--[autostart.lua]

hl.on("hyprland.start", function ()
  hl.exec_cmd("waybar & hyprpaper & dunst")
end)
