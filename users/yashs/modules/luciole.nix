{ inputs, config, ... }:
{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
    settings = {
      places_customized = true;
      schema_version = 1;
      windows = [ ];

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

      bookmarks = [
        {
          label = "Home";
          uri = "file://${config.home.homeDirectory}";
        }
        {
          label = "Documents";
          uri = "file://${config.home.homeDirectory}/Documents";
        }
        {
          label = "Downloads";
          uri = "file://${config.home.homeDirectory}/Downloads";
        }
        {
          label = "Keres";
          uri = "file://${config.home.homeDirectory}/.keres";
        }
        {
          label = "Pictures";
          uri = "file://${config.home.homeDirectory}/Pictures";
        }
        {
          label = "Study";
          uri = "file://${config.home.homeDirectory}/Study";
        }
        {
          label = "Trash";
          uri = "trash:///";
        }
      ];
    };
  };
}
