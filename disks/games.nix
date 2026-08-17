{
  disko.devices = {
    disk = {
      games = {
        device = "/dev/disk/by-id/ata-CT1000BX500SSD1_2116E598F7DA";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            games = {
              size = "100%";
              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/home/jack/games";
              };
            };
          };
        };
      };
    };
  };
}
