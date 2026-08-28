-- Hyprland Lua configuration
-- Based on the original ~/.config/hypr/hyprland.conf
-- Manually corrected after hyprlang2lua conversion.

local mainMod = "SUPER"

-- ===== MONITORS =====

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

-- ===== ANIMATIONS =====

hl.curve("fluent_decel", {
    type = "bezier",
    points = {
        { 0, 0.2 },
        { 0.4, 1 },
    },
})

hl.curve("easeOutCirc", {
    type = "bezier",
    points = {
        { 0, 0.55 },
        { 0.45, 1 },
    },
})

hl.curve("easeOutCubic", {
    type = "bezier",
    points = {
        { 0.33, 1 },
        { 0.68, 1 },
    },
})

hl.curve("fade_curve", {
    type = "bezier",
    points = {
        { 0, 0.55 },
        { 0.45, 1 },
    },
})

hl.animation({
    leaf = "windowsIn",
    enabled = false,
    speed = 4,
    bezier = "easeOutCubic",
    style = "popin 20%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = false,
    speed = 4,
    bezier = "fluent_decel",
    style = "popin 80%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 2,
    bezier = "fluent_decel",
    style = "slide",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 3,
    bezier = "fade_curve",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 3,
    bezier = "fade_curve",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = false,
    speed = 1,
    bezier = "easeOutCirc",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 10,
    bezier = "easeOutCirc",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 4,
    bezier = "fluent_decel",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 4,
    bezier = "easeOutCubic",
    style = "fade",
})

-- ===== KEYBINDINGS =====

-- About active window
hl.bind(
    mainMod .. " + A",
    hl.dsp.exec_cmd("hyprctl activewindow > /home/gleb/aboutActiveWindow.txt")
)

-- Show keybinds list
hl.bind(
    mainMod .. " + F1",
    hl.dsp.exec_cmd("/home/gleb/.config/show-keybinds.sh")
)

-- Terminal
hl.bind(
    mainMod .. " + Return",
    hl.dsp.exec_cmd("ghostty --gtk-single-instance=true")
)

hl.bind(
    "ALT + Return",
    hl.dsp.exec_cmd("[float; size 600 736] ghostty")
)

hl.bind(
    mainMod .. " + SHIFT + Return",
    hl.dsp.exec_cmd("[fullscreen] ghostty")
)

-- Yandex Music
hl.bind(
    mainMod .. " + M",
    hl.dsp.exec_cmd(
        "[float; size 770 650] exo-open /usr/share/applications/yandexmusic.desktop"
    )
)

-- Telegram
hl.bind(
    mainMod .. " + T",
    hl.dsp.exec_cmd("[float; size 600 736] Telegram")
    -- hl.dsp.exec_cmd("[float; size 600 736] tg-ws-proxy & Telegram")
)

-- AyuGram
hl.bind(
    mainMod .. " + ALT + T",
    hl.dsp.exec_cmd("[float; size 600 736] AyuGram")
    -- hl.dsp.exec_cmd("[float; size 600 736] tg-ws-proxy & Telegram")
)

-- LocalSend
hl.bind(
    mainMod .. " + S",
    hl.dsp.exec_cmd("localsend")
)

-- Browser
hl.bind(
    mainMod .. " + B",
    hl.dsp.exec_cmd("zen-browser")
)

-- Window management
hl.bind(
    mainMod .. " + Q",
    hl.dsp.window.close()
)

hl.bind(
    mainMod .. " + F",
    hl.dsp.window.fullscreen({
        mode = "fullscreen",
        action = "toggle",
    })
)

hl.bind(
    mainMod .. " + SHIFT + F",
    hl.dsp.window.fullscreen({
        mode = "maximized",
        action = "toggle",
    })
)

hl.bind(
    mainMod .. " + Space",
    function()
        hl.dispatch(
            hl.dsp.window.float({
                action = "toggle",
            })
        )

        hl.dispatch(
            hl.dsp.window.resize({
                x = 1111,
                y = 700,
                relative = false,
            })
        )

        hl.dispatch(
            hl.dsp.window.center()
        )
    end
)

hl.bind(
    mainMod .. " + P",
    hl.dsp.window.pseudo()
)

hl.bind(
    mainMod .. " + SHIFT + T",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/toggle-oppacity.sh")
)

-- File manager
hl.bind(
    mainMod .. " + E",
    hl.dsp.exec_cmd("[float; size 770 550] nemo")
)

hl.bind(
    "ALT + E",
    hl.dsp.exec_cmd("nemo")
)

-- Launcher
hl.bind(
    mainMod .. " + D",
    hl.dsp.exec_cmd("vicinae vicinae://open")
)

-- Screenshots
hl.bind(
    mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/screenshot.sh --copy")
)

hl.bind(
    "ALT + SHIFT + S",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/screenshot.sh --swappy")
)

hl.bind(
    "Print",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/screenshot.sh --copy")
)

hl.bind(
    mainMod .. " + Print",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/screenshot.sh --save")
)

hl.bind(
    mainMod .. " + SHIFT + Print",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/screenshot.sh --swappy")
)

-- Waybar toggle
hl.bind(
    mainMod .. " + SHIFT + B",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/toggle-waybar.sh")
)

-- Color picker
hl.bind(
    mainMod .. " + C",
    hl.dsp.exec_cmd("hyprpicker -a")
)

-- Wallpapers
hl.bind(
    mainMod .. " + W",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/wallpaper-picker.sh")
)

hl.bind(
    mainMod .. " + SHIFT + W",
    hl.dsp.exec_cmd("[float; size 925 615] /home/gleb/.config/scripts/waypaper.sh")
)

-- Notifications
hl.bind(
    mainMod .. " + N",
    hl.dsp.exec_cmd("swaync-client -t -sw")
)

-- Utilities
hl.bind(
    mainMod .. " + equal",
    hl.dsp.exec_cmd("woomer")
)

-- Lock screen
hl.bind(
    mainMod .. " + Escape",
    hl.dsp.exec_cmd("swaylock")
)

hl.bind(
    mainMod .. " + SHIFT + Escape",
    hl.dsp.exec_cmd("hyprlock")
)

hl.bind(
    "ALT + Escape",
    hl.dsp.exec_cmd("/home/gleb/.config/scripts/power-menu.sh")
)

-- Focus windows
hl.bind(
    mainMod .. " + left",
    hl.dsp.focus({ direction = "left" })
)

hl.bind(
    mainMod .. " + right",
    hl.dsp.focus({ direction = "right" })
)

hl.bind(
    mainMod .. " + up",
    hl.dsp.focus({ direction = "up" })
)

hl.bind(
    mainMod .. " + down",
    hl.dsp.focus({ direction = "down" })
)

hl.bind(
    mainMod .. " + h",
    hl.dsp.focus({ direction = "left" })
)

hl.bind(
    mainMod .. " + j",
    hl.dsp.focus({ direction = "down" })
)

hl.bind(
    mainMod .. " + k",
    hl.dsp.focus({ direction = "up" })
)

hl.bind(
    mainMod .. " + l",
    hl.dsp.focus({ direction = "right" })
)

-- Alter z-order
hl.bind(
    mainMod .. " + left",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

hl.bind(
    mainMod .. " + right",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

hl.bind(
    mainMod .. " + up",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

hl.bind(
    mainMod .. " + down",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

hl.bind(
    mainMod .. " + h",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

hl.bind(
    mainMod .. " + j",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

hl.bind(
    mainMod .. " + k",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

hl.bind(
    mainMod .. " + l",
    hl.dsp.window.alter_zorder({ mode = "top" })
)

-- Focus floating/tiled windows
hl.bind(
    "CTRL + ALT + up",
    hl.dsp.focus({ window = "floating" })
)

hl.bind(
    "CTRL + ALT + down",
    hl.dsp.focus({ window = "tiled" })
)

hl.bind(
    "CTRL + ALT + K",
    hl.dsp.focus({ window = "floating" })
)

hl.bind(
    "CTRL + ALT + J",
    hl.dsp.focus({ window = "tiled" })
)

-- Workspace management
hl.bind(
    mainMod .. " + 1",
    hl.dsp.focus({ workspace = 1 })
)

hl.bind(
    mainMod .. " + 2",
    hl.dsp.focus({ workspace = 2 })
)

hl.bind(
    mainMod .. " + 3",
    hl.dsp.focus({ workspace = 3 })
)

hl.bind(
    mainMod .. " + 4",
    hl.dsp.focus({ workspace = 4 })
)

hl.bind(
    mainMod .. " + 5",
    hl.dsp.focus({ workspace = 5 })
)

hl.bind(
    mainMod .. " + 6",
    hl.dsp.focus({ workspace = 6 })
)

hl.bind(
    mainMod .. " + 7",
    hl.dsp.focus({ workspace = 7 })
)

hl.bind(
    mainMod .. " + 8",
    hl.dsp.focus({ workspace = 8 })
)

hl.bind(
    mainMod .. " + 9",
    hl.dsp.focus({ workspace = 9 })
)

hl.bind(
    mainMod .. " + 0",
    hl.dsp.focus({ workspace = 10 })
)

-- Move window to workspace
hl.bind(
    mainMod .. " + SHIFT + 1",
    hl.dsp.window.move({
        workspace = 1,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 2",
    hl.dsp.window.move({
        workspace = 2,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 3",
    hl.dsp.window.move({
        workspace = 3,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 4",
    hl.dsp.window.move({
        workspace = 4,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 5",
    hl.dsp.window.move({
        workspace = 5,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 6",
    hl.dsp.window.move({
        workspace = 6,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 7",
    hl.dsp.window.move({
        workspace = 7,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 8",
    hl.dsp.window.move({
        workspace = 8,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 9",
    hl.dsp.window.move({
        workspace = 9,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + SHIFT + 0",
    hl.dsp.window.move({
        workspace = 10,
        follow = false,
    })
)

hl.bind(
    mainMod .. " + CTRL + c",
    hl.dsp.window.move({
        workspace = "empty",
    })
)

-- Move windows
hl.bind(
    mainMod .. " + SHIFT + left",
    hl.dsp.window.move({ direction = "l" })
)

hl.bind(
    mainMod .. " + SHIFT + right",
    hl.dsp.window.move({ direction = "r" })
)

hl.bind(
    mainMod .. " + SHIFT + up",
    hl.dsp.window.move({ direction = "u" })
)

hl.bind(
    mainMod .. " + SHIFT + down",
    hl.dsp.window.move({ direction = "d" })
)

hl.bind(
    mainMod .. " + SHIFT + h",
    hl.dsp.window.move({ direction = "l" })
)

hl.bind(
    mainMod .. " + SHIFT + j",
    hl.dsp.window.move({ direction = "d" })
)

hl.bind(
    mainMod .. " + SHIFT + k",
    hl.dsp.window.move({ direction = "u" })
)

hl.bind(
    mainMod .. " + SHIFT + l",
    hl.dsp.window.move({ direction = "r" })
)

-- Resize windows
hl.bind(
    mainMod .. " + CTRL + left",
    hl.dsp.window.resize({
        x = -80,
        y = 0,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + CTRL + right",
    hl.dsp.window.resize({
        x = 80,
        y = 0,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + CTRL + up",
    hl.dsp.window.resize({
        x = 0,
        y = -80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + CTRL + down",
    hl.dsp.window.resize({
        x = 0,
        y = 80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + CTRL + h",
    hl.dsp.window.resize({
        x = -80,
        y = 0,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + CTRL + j",
    hl.dsp.window.resize({
        x = 0,
        y = 80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + CTRL + k",
    hl.dsp.window.resize({
        x = 0,
        y = -80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + CTRL + l",
    hl.dsp.window.resize({
        x = 80,
        y = 0,
        relative = true,
    })
)

-- Move active windows
hl.bind(
    mainMod .. " + ALT + left",
    hl.dsp.window.move({
        x = -80,
        y = 0,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + ALT + right",
    hl.dsp.window.move({
        x = 80,
        y = 0,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + ALT + up",
    hl.dsp.window.move({
        x = 0,
        y = -80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + ALT + down",
    hl.dsp.window.move({
        x = 0,
        y = 80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + ALT + h",
    hl.dsp.window.move({
        x = -80,
        y = 0,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + ALT + j",
    hl.dsp.window.move({
        x = 0,
        y = 80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + ALT + k",
    hl.dsp.window.move({
        x = 0,
        y = -80,
        relative = true,
    })
)

hl.bind(
    mainMod .. " + ALT + l",
    hl.dsp.window.move({
        x = 80,
        y = 0,
        relative = true,
    })
)

-- Audio controls
hl.bind(
    "XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause")
)

hl.bind(
    "XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next")
)

hl.bind(
    "XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous")
)

hl.bind(
    "XF86AudioStop",
    hl.dsp.exec_cmd("playerctl stop")
)

hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle")
)

-- Brightness controls
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd("swayosd-client --brightness raise 5%+"),
    { locked = true }
)

hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd("swayosd-client --brightness lower 5%-"),
    { locked = true }
)

hl.bind(
    mainMod .. " + XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl set 100%"),
    { locked = true }
)

hl.bind(
    mainMod .. " + XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl set 0%"),
    { locked = true }
)

-- Volume controls
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("swayosd-client --output-volume +2 --max-volume=100"),
    {
        locked = true,
        repeating = true,
    }
)

hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("swayosd-client --output-volume -2"),
    {
        locked = true,
        repeating = true,
    }
)

hl.bind(
    mainMod .. " + f11",
    hl.dsp.exec_cmd("swayosd-client --output-volume +2 --max-volume=100"),
    {
        locked = true,
        repeating = true,
    }
)

hl.bind(
    mainMod .. " + f12",
    hl.dsp.exec_cmd("swayosd-client --output-volume -2"),
    {
        locked = true,
        repeating = true,
    }
)

-- Keyboard LED indicators
hl.bind(
    "CAPS + Caps_Lock",
    hl.dsp.exec_cmd("swayosd-client --caps-lock"),
    { release = true }
)

hl.bind(
    "Scroll_Lock",
    hl.dsp.exec_cmd("swayosd-client --scroll-lock"),
    { release = true }
)

hl.bind(
    "Num_Lock",
    hl.dsp.exec_cmd("swayosd-client --num-lock"),
    { release = true }
)

-- Mouse bindings
hl.bind(
    mainMod .. " + mouse:272",
    hl.dsp.window.drag()
)

hl.bind(
    mainMod .. " + mouse:273",
    hl.dsp.window.resize()
)

-- Workspace cycling with mouse wheel
hl.bind(
    mainMod .. " + mouse_down",
    hl.dsp.focus({ workspace = "e-1" })
)

hl.bind(
    mainMod .. " + mouse_up",
    hl.dsp.focus({ workspace = "e+1" })
)

-- Clipboard manager
hl.bind(
    mainMod .. " + V",
    hl.dsp.exec_cmd("vicinae vicinae:///launch/clipboard/history")
)

hl.bind(
    "ALT + tab",
    hl.dsp.exec_cmd("vicinae vicinae://launch/wm/switch-windows")
)

-- ===== LAYER RULES =====

hl.layer_rule({
    match = {
        namespace = "^(vicinae)$",
    },
    dim_around = true,
})

hl.layer_rule({
    match = {
        namespace = "^swaync-control-center$",
    },
    dim_around = true,
})

hl.layer_rule({
    match = {
        namespace = "^waypaper$",
    },
    dim_around = true,
})

-- ===== WINDOW RULES =====

hl.window_rule({
    match = {
        class = "^(1cv8t.exe)$",
    },
    border_size = 0,
})

hl.window_rule({
    match = {
        class = "^(Happ)$",
    },
    workspace = "10",
    float = true,
    move = "((monitor_w*0.559)) ((monitor_h*0.039))",
    size = "600 736",
})

hl.window_rule({
    match = {
        class = "^(xdg-desktop-portal-gtk)$",
    },
    float = true,
    size = "730 450",
})

hl.window_rule({
    match = {
        class = "^(nemo)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(1cv8ct.exe)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(1cv8t.exe)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(localsend)$",
    },
    float = true,
    size = "600 730",
})

hl.window_rule({
    match = {
        class = "^(org.gnome.Evince)$",
    },
    float = true,
    size = "670 860",
})

hl.window_rule({
    match = {
        class = "^(blueman-manager)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(Viewnior)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(imv)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(mpv)$",
    },
    float = true,
    idle_inhibit = "focus",
})

hl.window_rule({
    match = {
        class = "^(Aseprite)$",
    },
    float = true,
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    match = {
        class = "^(YandexMusic)$",
    },
    float = true,
    size = "770 650",
})

hl.window_rule({
    match = {
        class = "^(org.telegram.desktop)$",
    },
    float = true,
    move = "((monitor_w*0.0015)) ((monitor_h*0.039))",
    size = "600 736",
})

hl.window_rule({
    match = {
        class = "^(org.gnome.Calculator)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(waypaper)$",
    },
    float = true,
    pin = true,
})

hl.window_rule({
    match = {
        class = "^(zenity)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(org.gnome.FileRoller)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(org.pulseaudio.pavucontrol)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(SoundWireServer)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(sameboy-wrapped)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(file_progress)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(confirm)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(dialog)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(download)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(notification)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(error)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(confirmreset)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Open File)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(File Upload)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(branchdialog)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Confirm to replace files)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(File Operation Progress)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Transmission)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Volume Control)$",
    },
    float = true,
    size = "700 450",
    move = "((monitor_w*0.45)) ((monitor_h*0.05))",
})

hl.window_rule({
    match = {
        title = "^(Firefox — Sharing Indicator)$",
    },
    float = true,
    move = "(0) (0)",
})

hl.window_rule({
    match = {
        title = "^(Picture-in-Picture)$",
    },
    float = true,
    pin = true,
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    match = {
        class = "^(rofi)$",
    },
    pin = true,
})

hl.window_rule({
    match = {
        title = "^(.*imv.*)$",
    },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    match = {
        title = "^(.*mpv.*)$",
    },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    match = {
        class = "^(Unity)$",
    },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    match = {
        class = "^(zen)$",
    },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    match = {
        class = "^(evince)$",
    },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    match = {
        class = "^(xwaylandvideobridge)$",
    },
    opacity = "0.0 override 0.0 override",
    no_anim = true,
    no_initial_focus = true,
    max_size = "1 1",
    no_blur = true,
})

hl.window_rule({
    match = {
        float = 0,
        workspace = "w[t1]",
    },
    border_size = 0,
    rounding = 0,
})

hl.window_rule({
    match = {
        float = 0,
        workspace = "w[tg1]",
    },
    border_size = 0,
    rounding = 0,
})

hl.window_rule({
    match = {
        float = 0,
        workspace = "f[1]",
    },
    border_size = 0,
    rounding = 0,
})

hl.window_rule({
    match = {
        class = "^()$",
        title = "^()$",
    },
    opaque = true,
    no_shadow = true,
    no_blur = true,
})

hl.window_rule({
    match = {
        class = "^(firefox)$",
    },
    idle_inhibit = "fullscreen",
})

-- ===== WORKSPACE RULES =====

hl.workspace_rule({
    workspace = "w[t1]",
    gaps_out = 0,
    gaps_in = 0,
})

hl.workspace_rule({
    workspace = "w[tg1]",
    gaps_out = 0,
    gaps_in = 0,
})

hl.workspace_rule({
    workspace = "f[1]",
    gaps_out = 0,
    gaps_in = 0,
})

-- ===== MAIN CONFIGURATION =====

hl.config({
    debug = {
        disable_logs = false,
    },

    -- ===== GENERAL SETTINGS =====
    general = {
        gaps_in = 3,
        gaps_out = 6,
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgb(98971A)",
                    "rgb(CC241D)",
                },
                angle = 45,
            },

            inactive_border = 0x00000000,
        },

        layout = "dwindle",
    },

    -- ===== INPUT SETTINGS =====
    input = {
        kb_layout = "us,ru",
        kb_options = "grp:caps_toggle",
        numlock_by_default = true,
        repeat_delay = 300,
        follow_mouse = 0,
        float_switch_override_focus = 0,
        mouse_refocus = 0,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
        },
    },

    cursor = {
        hide_on_key_press = true,
    },

    -- ===== ANIMATIONS =====
    animations = {
        enabled = true,
    },

    -- ===== DWINDLE LAYOUT =====
    dwindle = {
        force_split = 2,
        special_scale_factor = 1.0,
        split_width_multiplier = 1.0,
        use_active_for_splits = true,
        preserve_split = true,
    },

    -- ===== MASTER LAYOUT =====
    master = {
        new_status = "master",
        special_scale_factor = 1,
    },

    -- ===== MISCELLANEOUS =====
    misc = {
        disable_hyprland_logo = true,
        always_follow_on_dnd = true,
        layers_hog_keyboard_focus = true,
        animate_manual_resizes = false,
        enable_swallow = true,
        focus_on_activate = true,
        disable_autoreload = 1,
        middle_click_paste = false,
    },

    binds = {
        movefocus_cycles_fullscreen = true,
    },

    -- ===== DECORATION =====
    decoration = {
        rounding = 0,

        blur = {
            enabled = true,
            size = 3,
            passes = 2,
            brightness = 1,
            contrast = 1.4,
            ignore_opacity = true,
            noise = 0,
            new_optimizations = true,
            xray = false,
        },

        shadow = {
            enabled = true,
            offset = "0 2",
            range = 20,
            render_power = 3,
            color = "rgba(00000055)",
        },
    },

    -- ===== XWAYLAND =====
    xwayland = {
        force_zero_scaling = true,
    },
})

-- ===== EXTERNAL CONFIG SOURCES =====
--
-- Source:
-- ~/.config/hypr/monitors.conf
--
-- This replaces:
-- source = ~/.config/hypr/monitors.conf
--
-- The file must be converted to monitors.lua and be available
-- through Lua's package.path.
require("monitors")

-- ===== EXEC-ONCE =====

hl.on("hyprland.start", function()
    hl.exec_cmd(
        "dbus-update-activation-environment --all --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
    )

    hl.exec_cmd(
        "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
    )

    hl.exec_cmd(
        "hyprctl setcursor Bibata-Modern-Ice 24 &"
    )

    hl.exec_cmd(
        "hyprlock"
    )

    hl.exec_cmd(
        "nm-applet &"
    )

    hl.exec_cmd(
        "poweralertd &"
    )

    hl.exec_cmd(
        "wl-clip-persist --clipboard both &"
    )

    hl.exec_cmd(
        "wl-paste --watch cliphist store &"
    )

    hl.exec_cmd(
        "sh -c 'sleep 1 && waybar &'"
    )

    hl.exec_cmd(
        "swaync &"
    )

    hl.exec_cmd(
        "vicinae server &"
    )

    hl.exec_cmd(
        "udiskie --automount --notify --smart-tray &"
    )

    hl.exec_cmd(
        "sh -c 'sleep 2 && awww-daemon &'"
    )

    hl.exec_cmd(
        "sleep 3 && ghostty --gtk-single-instance=true --quit-after-last-window-closed=false --initial-window=false"
    )

    hl.exec_cmd(
        "swayosd-server"
    )
end)
