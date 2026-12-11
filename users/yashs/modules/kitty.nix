{ ... }:

{
  programs.kitty = {
    enable = true;

    settings = {
      font_size = 18;
      font_family = "monospace";
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";

      cursor_shape = "beam";
      cursor_trail = 1;

      window_margin_width = "10 15";
      window_resize_step_cells = 5;
      window_resize_step_lines = 2;
      confirm_os_window_close = 0;

      background_opacity = 0.9;
      background_blur = 1;

      enable_audio_bell = false;
      force_ltr = false;
      detect_urls = true;

      # background = "#1d2021";
      # foreground = "#d4be98";
      #
      # selection_background = "#d4be98";
      # selection_foreground = "#1d2021";
      #
      # cursor = "#a89984";
      # cursor_text_color = "background";
      #
      # color0 = "#665c54";
      # color8 = "#928374";
      #
      # color1 = "#ea6962";
      # color9 = "#ea6962";
      #
      # color2  = "#a9b665";
      # color10 = "#a9b665";
      #
      # color3  = "#e78a4e";
      # color11 = "#d8a657";
      #
      # color4  = "#7daea3";
      # color12 = "#7daea3";
      #
      # color5  = "#d3869b";
      # color13 = "#d3869b";
      #
      # color6  = "#89b482";
      # color14 = "#89b482";
      #
      # color7  = "#d4be98";
      # color15 = "#d4be98";
      #
      # active_tab_foreground = "#444444";
      # active_tab_background = "#d4be98";
      # inactive_tab_foreground = "#d4be98";
      # inactive_tab_background = "#171a1a";
    };

    keybindings = {
      "ctrl+equal" = "change_font_size all +1.0";
      "ctrl+minus" = "change_font_size all -1.0";
      "ctrl+backspace" = "change_font_size all 0";
    };

    extraConfig = ''
      include ~/.config/kitty/themes/noctalia.conf
    '';

  };
}

