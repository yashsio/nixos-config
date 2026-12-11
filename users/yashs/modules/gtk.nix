{ pkgs, config, ... }:

{
  gtk = {
    enable = true;
    colorScheme = "dark";

    gtk3.bookmarks = [
      "file://${config.home.homeDirectory} Home"
      "file://${config.home.homeDirectory}/Documents Documents"
      "file://${config.home.homeDirectory}/Downloads Downloads"
      "file://${config.home.homeDirectory}/.keres Keres"
      "file://${config.home.homeDirectory}/Pictures Pictures"
      "file://${config.home.homeDirectory}/Study Study"
      "trash:/// Trash"
    ];

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
 
    iconTheme = {
      name = "Gruvbox-Plus-Dark";
      package = pkgs.gruvbox-plus-icons.override {
        folder-color = "highland";
      };
    }; 
  };  
}
