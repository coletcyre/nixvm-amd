{ config, pkgs, ... }:

{
  fileSystems."/mnt/sharedstorage" = {
    device = "/dev/disk/by-uuid/96415530-77da-4fbf-884c-6aeaff547f12";                
    fsType = "ext4"; 
    options = [
      "defaults"
      "nofail" 
    ];
  };

  systemd.tmpfiles.rules = [
    "d /mnt/sharedstorage/games 0755 airah users -"
    "d /mnt/sharedstorage/llms 0755 airah users -"
  ];
}

