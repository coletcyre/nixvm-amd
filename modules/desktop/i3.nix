{ config, pkgs, ... }:

{
  services.xserver.windowManager.i3.enable = true;

  systemd.user.tmpfiles.rules = [
    "d %h/.config/i3 0755 - - - -"

    "L+ %h/.config/i3/config - - - - ${./files/i3/config}"

  ];

}

