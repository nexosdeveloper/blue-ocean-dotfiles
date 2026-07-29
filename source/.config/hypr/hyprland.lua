-- ────────────────────────────
-- HYPRLAND v0.55+ — Lua config
-- HyDE Blue Ocean ✦ Waybar ✦ Rofi
-- ────────────────────────────

------------------
---- МОНИТОРЫ ----
------------------
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})


---------------------
---- ПЕРЕМЕННЫЕ ----
---------------------
local terminal = "kitty"
local C = require("colors")


------------------------
---- АВТОЗАПУСК ----
------------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("dunst")
    hl.exec_cmd("waydroid session start")
end)


---------------------------------
---- ПЕРЕМЕННЫЕ ОКРУЖЕНИЯ ----
---------------------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GDK_BACKEND", "wayland")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("NIXOS_OZONE_WAYLAND_OPT", "1")
hl.env("WLR_DRM_NO_MODIFIERS", "1")


-----------------------------
---- ВНЕШНИЙ ВИД (general) ----
-----------------------------
hl.config({
    general = {
        gaps_in        = 4,
        gaps_out       = 8,
        border_size    = 2,
        allow_tearing  = false,
        layout         = "dwindle",
        resize_on_border = false,

        col = {
            active_border   = C.active_border(45),
            inactive_border = C.rgba(C.surface2, 0.93),
        },
    },

    decoration = {
        rounding       = 14,
        rounding_power = 2,
        active_opacity   = 1.0,
        inactive_opacity = 0.92,
        fullscreen_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 20,
            render_power = 3,
            color        = 0x66000000,
        },

        blur = {
            enabled          = true,
            size             = 60,
            passes           = 60,
            vibrancy         = 0.05,
            noise            = 0.01,
            contrast         = 0.9,
            brightness       = 0.8,
            popups           = true,
            popups_ignorealpha = 0.2,
            new_optimizations = true,
        },
    },
})


-----------------
---- АНИМАЦИИ ----
-----------------
hl.curve("overshot",  { type = "bezier", points = { { 0.05, 0.9 },  { 0.1, 1.15 }  } })
hl.curve("wind",      { type = "bezier", points = { { 0.05, 0.9 },  { 0.1, 1.05 }  } })
hl.curve("smoothOut", { type = "bezier", points = { { 0.36, 0 },    { 0.66, -0.56 } } })
hl.curve("smooth",    { type = "bezier", points = { { 0.25, 0.1 },  { 0.25, 1.0 }  } })
hl.curve("quick",     { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 }     } })

hl.animation({ leaf = "global",        enabled = true,  speed = 1,    bezier = "default"  })
hl.animation({ leaf = "windows",       enabled = true,  speed = 5,    bezier = "wind",     style = "slide"       })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4,    bezier = "overshot", style = "slide"       })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 4,    bezier = "smoothOut",style = "slide"       })
hl.animation({ leaf = "border",        enabled = true,  speed = 10,   bezier = "default"  })
hl.animation({ leaf = "borderangle",   enabled = true,  speed = 30,   bezier = "default",  style = "once"        })
hl.animation({ leaf = "fade",          enabled = true,  speed = 7,    bezier = "default"  })
hl.animation({ leaf = "fadeDim",       enabled = true,  speed = 7,    bezier = "default"  })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 5,    bezier = "wind",     style = "slidevert"   })
hl.animation({ leaf = "layers",        enabled = true,  speed = 4,    bezier = "smooth",   style = "fade"        })


-----------------
---- ВВОД ----
-----------------
hl.config({
    input = {
        kb_layout  = "us,ru",
        kb_options = "grp:alt_shift_toggle",

        follow_mouse           = 1,
        float_switch_override_focus = 2,
        sensitivity            = 0,
        accel_profile          = "flat",

        touchpad = {
            natural_scroll     = true,
            disable_while_typing = true,
            scroll_factor      = 0.5,
        },
    },
})

--------------------
---- КУРСОР ----
--------------------
hl.config({
    cursor = {
        inactive_timeout = 3,
        no_hardware_cursors = false,
    },
})


------------------
---- ЖЕСТЫ ----
------------------
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})


---------------------------------
---- DWINDLE / MASTER / MISC ----
---------------------------------
hl.config({
    dwindle = {
        preserve_split    = true,
        force_split       = 2,
        smart_split       = false,
        smart_resizing    = true,
        special_scale_factor = 0.8,
        split_width_multiplier = 1.0,
    },
})

hl.config({
    misc = {
        disable_autoreload = false,
        enable_swallow     = true,
        swallow_regex      = "^(" .. terminal .. ")$",
        focus_on_activate  = true,
        animate_mouse_windowdragging = false,
        disable_hyprland_logo = true,
        initial_workspace_tracking = false,
        force_default_wallpaper = -1,
    },
})


-------------------------
---- ПРАВИЛА ОКОН ----
-------------------------
hl.window_rule({
    name   = "floating-term",
    match  = { class = "floating-term" },
    float  = true,
    size   = "842 600",
    center = true,
})

hl.window_rule({
    name   = "rofi-float",
    match  = { class = "Rofi" },
    float  = true,
    center = true,
    size   = "60% 60%",
})

hl.window_rule({
    name   = "pip",
    match  = { title = "^(Picture-in-Picture)$" },
    float  = true,
    pin    = true,
})

hl.window_rule({
    name   = "pavucontrol",
    match  = { class = "pavucontrol" },
    float  = true,
    center = true,
    size   = "900 700",
})

hl.window_rule({
    name   = "blueman",
    match  = { class = "blueman-manager" },
    float  = true,
    center = true,
})


-------------------------
---- ПРАВИЛА СЛОЁВ ----
-------------------------
hl.layer_rule({
    name  = "bar-blur",
    match = { namespace = "^bar-.*$" },
    blur = true,
})

hl.layer_rule({
    name  = "rofi-blur",
    match = { namespace = "^rofi$" },
    blur = true,
    ignore_alpha = 0.0,
})


------------------
---- ХОТКЕИ ----
------------------
local mainMod = "SUPER"

-- Закрыть окно: Win + Q
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- Терминал: Win + T
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))

-- Floating терминал: Win + Shift + T
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(terminal .. " --class floating-term"))

-- Rofi: Win + Space
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("pkill rofi || rofi -show combi -theme ~/.config/rofi/config.rasi"))

-- Rofi: Win alone (осторожно — может не сработать, если драйвер перехватывает Super)
hl.bind(mainMod .. " + SUPER_L", hl.dsp.exec_cmd("pgrep -x rofi || rofi -show combi -theme ~/.config/rofi/config.rasi"))

-- Навигация по окнам (hjkl)
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "d" }))

-- Перемещение окон (hjkl)
hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.move({ direction = "d" }))

-- Перемещение окон мышкой: зажать Win и тащить
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),  { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Рабочие столы
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Фуллскрин, флоатинг, псевдо
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ action = "set" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "unset" }))
hl.bind(mainMod .. " + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P",         hl.dsp.window.pseudo())
hl.bind(mainMod .. " + B",         hl.dsp.layout("splitratio", -0.15))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.layout("splitratio", 0.15))

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Скриншоты
hl.bind("Print",                   hl.dsp.exec_cmd("grimblast --notify copysave area"))
hl.bind(mainMod .. " + Print",     hl.dsp.exec_cmd("grimblast --notify copysave output"))

-- Медиа-клавиши
hl.bind("XF86AudioRaiseVolume",    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",           hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true })
hl.bind("XF86AudioMicMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true })
hl.bind("XF86MonBrightnessUp",     hl.dsp.exec_cmd("brightnessctl s +5%"),                            { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",   hl.dsp.exec_cmd("brightnessctl s 5%-"),                            { locked = true, repeating = true })

-- Система
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("ags -t 'verification'"))
hl.bind(mainMod .. " + R",         hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + L",         hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + Escape", hl.dsp.exec_cmd("hyprctl dispatch exit"))
hl.on("hyprland.start", function ()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww img /home/timka/Images/image.jpg")
end)

