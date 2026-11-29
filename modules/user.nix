{ pkgs, ... }:

{
  users.users.yashs = {
    isNormalUser = true;
    home = "/home/yashs";
    extraGroups = [ "networkmanager" "wheel" "video" "render" "libvirtd" ];
    shell = pkgs.fish; 
  };
}
