# NixOS VM configuration.
{ config, pkgs, lib, modulesPath, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../modules/system/shared/default.nix
  ];

  services.qemuGuest.enable = true;

  services.spice-vdagentd.enable = true;

  services.spice-webdavd.enable = true;

  networking.interfaces.enp1s0.useDHCP = true;

  networking.firewall.enable = true;

  networking.hostName = "vm-x64-kvm";
}
