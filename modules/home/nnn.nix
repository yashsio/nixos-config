{ pkgs, ... }:

{
  programs.nnn = {
    enable = true;
    package = pkgs.nnn.override { withNerdIcons = true; };

    bookmarks = {
      d = "~/Downloads";
      D = "~/Documents";
      p = "~/Pictures";
      v = "~/Videos";
      c = "~/.config";
    };
  
    # plugins = {
    #   src = (pkgs.fetchFromGitHub {
    #     owner = "jarun";
    #     repo = "nnn";
    #     rev = "v5.3";
    #     sha256 = "sha256-l6/q3eFX/M4hvxOuKm31Xh+UBV+McvH09Sa7yK2/+W4=";
    #   }) + "/plugins";
    #
    #   mappings = {
    #     f = "finder";
    #     o = "fzopen";
    #     c = "fzcd";
    #     p = "fzplug";
    #     v = "preview-tui";
    #     z = "dragdrop";
    #     j = "autojump";
    #     d = "diffs";
    #     m = "nmount";
    #     x = "!chmod +x \"$nnn\"";
    #   };
    # };
  
    enableBashIntegration = true;
    enableFishIntegration = true;
  }; 
}
