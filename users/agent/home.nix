{ inputs, ... }:

{ lib, pkgs, ... }:

{
  imports =
  [
    ../../modules/home/bash.nix
    ../../modules/home/direnv.nix
    ../../modules/home/fish.nix
    ../../modules/home/foot.nix
    ../../modules/home/git.nix
    ../../modules/home/gpg.nix
    ../../modules/home/gtk.nix
    ../../modules/home/librewolf.nix
    ../../modules/home/luciole.nix
    ../../modules/home/neovim.nix
    ../../modules/home/nnn.nix
    ../../modules/home/noctalia.nix
    ../../modules/home/qt.nix
    ../../modules/home/starship.nix
    ../../modules/home/tmux.nix
    ../../modules/home/umbriel.nix
    ../../modules/home/xdg.nix
  ];

  home.stateVersion = "26.05";

  home.enableNixpkgsReleaseCheck = false;

  # Packages
  home.packages = with pkgs; [
    zip
    unzip

    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer

    clang
    clang-tools
    cmake
    gnumake
    pkg-config

    tree-sitter
    ripgrep
    fd
    fzf
    bat
    jq

    python3
    uv

    wl-clipboard
    qt6.qtwayland
    curl

    opencode

    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
  ]; 


  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  home.sessionVariables = {
    LANG = "en_US.UTF-8";
    LC_CTYPE = "en_US.UTF-8";
    LC_ALL = "en_US.UTF-8";
    EDITOR = "nvim";
  };

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Original-Ice";
    package = pkgs.bibata-cursors;
  }; 
}
