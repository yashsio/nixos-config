{ ... }:

{
  programs.noctalia = {
    enable = true;
    settings = {
      config_version = 20;
    
      accessibility.font_scale = 1.5000000149011612;
    
      bar = {
        order = [ "default" "bar1" ];
    
        bar1 = {
          capsule_radius = 0;
          center = [ ];
          enabled = true;
          end = [
            "sysmon"
            "spacer_15"
            "spacer_14"
            "media"
            "spacer_7"
            "spacer_11"
            "brightness"
            "spacer_6"
            "spacer_10"
            "battery"
            "spacer_4"
            "spacer_9"
            "network"
            "spacer_8"
            "spacer_3"
            "volume"
            "spacer_12"
            "spacer_13"
            "clock"
          ];
          margin_ends = 0;
          padding = 15;
          radius = 0;
          shadow = false;
          start = [ "workspaces" "spacer_2" "active_window" "spacer_5" "privacy" "tray" ];
          thickness = 30;
        };
    
        default = {
          capsule_radius = 0;
          enabled = false;
          end = [
            "media"
            "spacer_7"
            "brightness"
            "spacer_6"
            "spacer_10"
            "battery"
            "spacer_4"
            "spacer_9"
            "network"
            "spacer_8"
            "spacer_3"
            "volume"
          ];
          margin_ends = 0;
          padding = 15;
          radius = 0;
          shadow = false;
          start = [ "workspaces" "spacer_2" "active_window" "spacer_5" "privacy" "tray" ];
          thickness = 30;
        };
      };
    
      desktop_widgets.enabled = false;
    
      dock = {
        auto_hide = true;
        auto_hide_reveal_delay_ms = 0;
        launcher_position = "start";
        pinned = [ "footclient" "helium" "librewolf" "thunar" ];
        radius = 0;
        reserve_space = false;
        shadow = false;
        show_dots = true;
      };
    
      idle = {
        behavior_order = [ "lock" "screen-off" "lock-and-suspend" ];
    
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 600.0;
          };
    
          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = true;
            timeout = 900.0;
          };
    
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 660.0;
          };
        };
      };
    
      location = {
        custom_schedule = true;
        sunrise = "07:30";
        sunset = "18:30";
      };
    
      lockscreen_widgets = {
        enabled = false;
        schema_version = 2;
        widget_order = [
          "lockscreen-login-box@winit"
          "lockscreen-login-box@eDP-1"
          "lockscreen-widget-0000000000000002"
          "lockscreen-widget-0000000000000005"
        ]; 
        grid = {
          cell_size = 8;
          major_interval = 4;
          visible = true;
        };
        widget = {
          "lockscreen-login-box@eDP-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 960.0;
            cy = 898.0;
            output = "eDP-1";
            placement_height = 1080.0;
            placement_width = 1920.0;
            rotation = 0.0;
            type = "login_box"; 
            settings = {
              background_color = "surface_container";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_media_controls = true;
              show_password_reveal = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
          }; 
          "lockscreen-login-box@winit" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 961.0223999023438;
            cy = 887.2942504882812;
            output = "winit";
            placement_height = 1080.0;
            placement_width = 1920.0;
            rotation = 0.0;
            type = "login_box"; 
            settings = {
              background_color = "surface_container";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_media_controls = true;
              show_password_reveal = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
          }; 
          lockscreen-widget-0000000000000002 = {
            box_height = 0.0;
            box_width = 0.0;
            cx = 960.0;
            cy = 540.0;
            output = "eDP-1";
            placement_height = 1080.0;
            placement_width = 1920.0;
            rotation = 0.0;
            type = "fancy_audio_visualizer";
            settings = {
              background = false;
              visualization_mode = "all";
            };
          };
          lockscreen-widget-0000000000000005 = {
            box_height = 0.0;
            box_width = 0.0;
            cx = 960.0;
            cy = 340.6000061035156;
            output = "eDP-1";
            placement_height = 1080.0;
            placement_width = 1920.0;
            rotation = 0.0;
            type = "clock";
            settings = {
              center_text = true;
              clock_style = "digital";
              font_family = "Iosevka NF ExtraBold";
            };
          };
        };
      };
    
      nightlight.enabled = true;
    
      plugins.source = [
        {
          kind = "git";
          location = "https://github.com/noctalia-dev/official-plugins";
          name = "official";
        }
        {
          enabled = false;
          kind = "git";
          location = "https://github.com/noctalia-dev/community-plugins";
          name = "community";
        }
      ];
    
      shell = {
        circular_avatar = false;
        clipboard_history_max_entries = 500;
        corner_radius_scale = 0.0;
        font_family = "Iosevka Nerd Font";
        offline_mode = true;
        polkit_agent = true;
        popup_shadows = false;
        settings_expand_all_groups = true;
    
        animation = {
          enabled = false;
          speed = 0.10000000149011612;
        };
    
        launcher = {
          categories = false;
          default_view = "all";
          fetch_exchange_rates = false;
          layout = "simple";
        };
    
        panel = {
          open_near_click_control_center = true;
          session_placement = "floating";
          session_position = "center";
          shadow = false;
        };
      };
    
      theme = {
        builtin = "Kanagawa";
        community_palette = "Gruvbox Material Hard";
        mode = "dark";
        shell_mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "soft";
    
        templates = {
          builtin_ids = [
            "btop"
            "cava"
            "emacs"
            "gtk3"
            "gtk4"
            "kcolorscheme"
            "kitty"
            "luciole"
            "qt"
            "umbriel"
          ];
          enable_community_templates = false;
        };
      };
    
      wallpaper = {
        directory = "/home/yashs/Pictures/Wallpapers";
      };
    
      weather.enabled = false;
    
      widget = {
        active_window = {
          show_empty_label = true;
          title_scroll = "on_hover";
        };
    
        battery = {
          custom_label = "BAT:";
          display_mode = "none";
          show_glyph = false;
        };
    
        brightness = {
          custom_label = "BRT:";
          show_glyph = false;
        };
    
        clock.format = "{:L%a %b %d %I:%M %p}\n";
    
        control-center.glyph = "settings";
    
        media = {
          custom_label = "MED:";
          show_glyph = false;
        };
    
        network = {
          custom_label = "NET:";
          show_glyph = false;
          show_vpn_label = true;
        };
    
        notifications = {
          custom_label = "NOT:";
          show_glyph = false;
        };
    
        privacy.hide_inactive = true;
    
        spacer_10 = {
          custom_label = "|";
          length = 8;
          show_glyph = false;
          type = "spacer";
        };
    
        spacer_11 = {
          custom_label = "|";
          length = 8;
          show_glyph = false;
          type = "spacer";
        };
    
        spacer_12 = {
          length = 10;
          type = "spacer";
        };
    
        spacer_13 = {
          custom_label = "|";
          length = 8;
          show_glyph = false;
          type = "spacer";
        };
    
        spacer_14 = {
          custom_label = "|";
          length = 8;
          show_glyph = false;
          type = "spacer";
        };
    
        spacer_15 = {
          length = 10;
          show_glyph = false;
          type = "spacer";
        };
    
        spacer_2.type = "spacer";
    
        spacer_3 = {
          custom_label = "|";
          length = 8;
          type = "spacer";
        };
    
        spacer_4 = {
          length = 10;
          type = "spacer";
        };
    
        spacer_5.type = "spacer";
    
        spacer_6 = {
          length = 10;
          type = "spacer";
        };
    
        spacer_7 = {
          length = 10;
          show_glyph = false;
          type = "spacer";
        };
    
        spacer_8 = {
          length = 10;
          type = "spacer";
        };
    
        spacer_9 = {
          custom_label = "|";
          length = 8;
          show_glyph = false;
          type = "spacer";
        };
    
        sysmon = {
          custom_label = "CPU:";
          show_glyph = false;
          visualization = "none";
        };
    
        volume = {
          custom_label = "VOL:";
          show_glyph = false;
        };

        workspaces = {
          hide_when_empty = true;
          style = "minimal";
        };
      };
    };
 
  };
}

