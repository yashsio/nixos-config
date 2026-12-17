{ inputs, lib, ... }:
let
  spawn = cmd: { action = "spawn ${cmd}"; repeat = false; };
  noctalia = msg: spawn "noctalia msg ${msg}";
  media = msg: { action = "spawn noctalia msg ${msg}"; allow_when_locked = true; repeat = true; };

  workspaceKeys = name: ws:
    [
      { name = "Mod+${name}"; value = "workspace-switch --index ${toString ws}"; }
      { name = "Mod+Shift+${name}"; value = "window-move-to-workspace --index ${toString ws}"; }
    ];
  workspaceBinds = builtins.listToAttrs (
    lib.concatMap (ws: workspaceKeys (if ws == 10 then "0" else toString ws) ws) (lib.range 1 10)
  );
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    settings = {
      include.optional.files = [ "noctalia.toml" ];

      general = {
        mod_key = "Super";
        show_cheatsheet = false;
        focus_on_activate = true;
        xwayland = true;
        xwayland_native_resolution = true;
        xwayland_xsettings = true;
        autostart = [ 
          "noctalia"
          "foot --server"
          "wl-paste --type text --watch cliphist store"
          "wl-paste --type image --watch cliphist store"
          "dbus-update-activation-environment --systemd --all"
          "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
          "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
        ];
      };

      environment = {
        XCURSOR_SIZE = "25";
        HYPRCURSOR_SIZE = "25";
        TERMINAL = "footclient";
        GTK_THEME = "Adwaita:dark";
        MOZ_ENABLE_WAYLAND = "1";
        QT_QPA_PLATFORM = "wayland";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
      };

      layout = {
        mode = "master";
        gap = 5;
        master = {
          position = "left";
          default_width_fraction = 0.55;
          new_on_top = false;
          new_becomes_master = false;
        };
        struts = {
          left = 10;
          right = 10;
          top = 10;
          bottom = 10;
        };
      };

      input = {
        middle_click_paste = false;
        client_window_drag = true;
        keyboard = {
          layout = "us";
          variant = "";
          model = "";
          options = "";
        };
        focus = {
          follows_mouse = "always";
          hover_raises = true;
        };
        mouse.sensitivity = 0.0;
        touchpad = {
          natural_scroll = false;
          sensitivity = 0.0;
        };
        cursor = {
          size = 25;
          hide_timeout_ms = 5000;
          hide_when_typing = false;
        };
        device = [
          { name = "elan1203:00-04f3:307a-touchpad"; sensitivity = 0.5; }
          { name = "liteon-dell-wireless-device-mouse"; sensitivity = 0.5; }
        ];
      };

      output."eDP-1" = {
        mode = "1920x1080@144";
        position = [ 0 0 ];
        scale = 1.0;
        workspace_axis = "horizontal";
        workspaces = 10;
      };

      animation = {
        enabled = true;
        workspaces.style = "slide";
      };

      appearance = {
        border_width = 2;
        corner_radius = 0;
        outer_border_width = 0;
        shadow.enabled = false;
        blur.enabled = false;
      };

      keybinds = workspaceBinds // {
        "Mod+C" = noctalia "panel-toggle clipboard";
        "Mod+D" = noctalia "panel-toggle launcher";
        "Mod+O" = noctalia "panel-toggle session";
        "Mod+W" = noctalia "panel-toggle wallpaper";
        "Mod+S" = noctalia "settings-toggle";
        "Ctrl+Shift+S" = noctalia "screenshot-fullscreen";
        "PRINT" = noctalia "screenshot-region";
        "Mod+Shift+Backspace" = noctalia "session lock";
        "Mod+Ctrl+B" = noctalia "bar-toggle";
        "Mod+Return" = spawn "footclient";
        "Mod+F" = spawn "librewolf";
        "Alt+F" = spawn "librewolf --private-window";
        "Mod+L" = spawn "librewolf -P Work";
        "Mod+E" = spawn "luciole";
        "Ctrl+Shift+L" = "workspace-set-layout toggle";

        "Mod+Q" = "window-close";
        "Alt+Return" = "window-toggle-fullscreen";
        "Mod+V" = "window-toggle-floating";
        "Mod+H" = "column-focus-first";
        "Mod+M" = "window-swap-left";
        "Mod+Shift+Right" = "window-modify-primary-extent +0.05";
        "Mod+Shift+Left" = "window-modify-primary-extent -0.05";
        "Mod+N" = "window-focus-next";
        "Mod+P" = "window-focus-previous";
        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Up" = "window-focus-up";
        "Mod+Down" = "window-focus-down";
        "Mod+WheelDown" = "workspace-next";
        "Mod+WheelUp" = "workspace-previous";
    
        "F1" = media "volume-mute";
        "F2" = media "volume-down";
        "F3" = media "volume-up";
        "F4" = media "mic-mute";
        "F5" = media "power-cycle";
        "F7" = media "brightness-down";
        "F8" = media "brightness-up";
        "XF86AudioPrev" = media "media previous";
        "XF86AudioPlay" = media "media play";
        "XF86AudioPause" = media "media pause";
        "XF86AudioNext" = media "media next";
      };

      window_rule = [
        {
          match.app_id = "^xdg-desktop-portal-gtk$";
          match.title = "^$";
          default_floating = true;
          default_floating_size_px = { width = 886; height = 570; };
          default_position = { x = 0; y = 0; anchor = "center"; };
        }
        {
          match.title = "^Export Image.*$";
          default_floating = true;
          default_position = { x = 0; y = 0; anchor = "center"; };
        }
        {
          match.app_id = "^metadata-editor$";
          default_floating = true;
          default_position = { x = 0; y = 0; anchor = "center"; };
        }
      ];

    };
  };
}
