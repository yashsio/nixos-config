{ inputs, currentSystemName, ... }:

{ lib, pkgs, ... }:

{
  imports =
  [
    ../../modules/home/bash.nix
    ../../modules/home/direnv.nix
    ../../modules/home/fastfetch.nix
    ../../modules/home/fish.nix
    ../../modules/home/foot.nix
    ../../modules/home/git.nix
    ../../modules/home/gpg.nix
    ../../modules/home/gtk.nix
    ../../modules/home/jujutsu.nix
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
  ] ++ lib.optionals (currentSystemName == "tuf-laptop-amd") [
    ../../modules/home/keepassxc.nix
    ../../modules/home/kitty.nix
    ../../modules/home/libreoffice.nix
    ../../modules/home/mpv.nix
    ../../modules/home/obs-studio.nix
    ../../modules/home/obsidian.nix
    ../../modules/home/zathura.nix
  ] ++ lib.optionals (currentSystemName == "vm-x64-kvm") [
  ];

  home.stateVersion = "26.05";

  home.enableNixpkgsReleaseCheck = false;

  # Packages
  home.packages = with pkgs; [
    nur.repos.yashsio.keres-cli
    nur.repos.yashsio.aether

    zip
    unzip
    libarchive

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

    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
  ] ++ (lib.optionals (currentSystemName == "vm-x64-kvm") [
    opencode
  ]) ++ (lib.optionals (currentSystemName == "tuf-laptop-amd") [
    gimp
    inkscape
    podman-compose
    cmatrix
    btop
    imagemagick
  ]);


  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  home.sessionVariables = {
    LANG = "en_US.UTF-8";
    LC_CTYPE = "en_US.UTF-8";
    LC_ALL = "en_US.UTF-8";
    EDITOR = "nvim";
    NNN_COLORS = "#cbadd18f";
    NNN_FCOLORS = "cbd18fad00d38f66cbadbacb";
    NNN_FIFO = "/tmp/nnn.fifo";
  };

  # home.file.".local/bin/" = {
  #   source = ./scripts;
  #   recursive = true;
  # }; 

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Original-Ice";
    package = pkgs.bibata-cursors;
  }; 
}
