# NixOS nixos configuration.
{ config, pkgs, lib, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../modules/system/nixos/audio.nix
    ../../modules/system/nixos/graphics.nix
    #../../modules/system/nixos/kubernetes.nix
    ../../modules/system/nixos/services-nixos.nix
    ../../modules/system/nixos/bluetooth.nix
    ../../modules/system/nixos/virtualization.nix
    ../../modules/system/shared/default.nix
  ];

  boot.initrd.kernelModules = [ "amdgpu" ];

  boot.kernelModules = [ "kvm" "kvm_amd" ];

  networking.hostName = "tuf-laptop-amd";

  zramSwap.enable = true;

  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
