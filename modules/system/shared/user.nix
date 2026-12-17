{ pkgs, ... }:

{
  users.users.yashs = {
    isNormalUser = true;
    home = "/home/yashs";
    extraGroups = [ "networkmanager" "wheel" "video" "render" "libvirtd" ];
    shell = pkgs.fish; 
  };

  users.users.agent = {
    isNormalUser = true;
    home = "/home/agent";
    extraGroups = [ "kvm" ];
    shell = pkgs.fish;
  };
}
