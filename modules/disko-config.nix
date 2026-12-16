{ currentSystemName, ... }:
{
  disko.devices.disk.main = {
    type = "disk";
    device = if currentSystemName == "tuf-laptop-amd" then "/dev/nvme0n1" else "/dev/vda";

    content = {
      type = "gpt";
      partitions = {
        ESP = {
          size = "1G";
          type = "EF00";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [ "umask=0077" ];
          };
        };

        root = {
          size = "100%";
          content = if currentSystemName == "tuf-laptop-amd" then {
            type = "luks";
            name = "cryptroot";
            settings.allowDiscards = true;
            extraFormatArgs = [ "--sector-size 4096" ];
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/";
            };
          } else {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        };
      };
    };
  };
}
