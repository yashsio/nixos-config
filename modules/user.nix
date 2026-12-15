{ pkgs, ... }:

{
  users.users.yashs = {
    isNormalUser = true;
    home = "/home/yashs";
    extraGroups = [ "networkmanager" "wheel" "video" "render" "libvirtd" ];
    shell = pkgs.fish; 
  };

  # users.users.weak-user = {
  #   isNormalUser = true;
  #   home = "/home/weak-user";
  #   extraGroups = [ "kvm" ];
  #   shell = pkgs.fish;
  # };
}
