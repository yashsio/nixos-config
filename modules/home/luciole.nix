{ inputs, config, ... }:
{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
    settings = {
      schema_version = 1;

      browser = {
        always_show_tab_bar = false;
        chooser_show_preview = true;
        corner_radius_scale = 0.0;
        drop_action = "move";
        grid_icon_size = 160;
        list_icon_size = 64;
        show_hidden = true;
        show_preview = false;
        sidebar_width = 160;
        view_mode = "grid";
      }; 
    };
  };
}
