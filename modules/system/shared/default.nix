# Configuration shared by both host and VM.
{ config, pkgs, lib, ... }: {
  imports = [
    ./env.nix
    ./fonts.nix
    ./packages.nix
    ./settings.nix
    ./security.nix
    ./locale.nix
    ./networking.nix
    ./services.nix
    ./user.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  system.stateVersion = "26.05";
}

