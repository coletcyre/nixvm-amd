{ config, pkgs, ... }:

{
  services.xserver.windowManager.i3.enable = true;

  systemd.user.tmpfiles.rules = [
    "d %h/.config/i3 0755 - - - -"

    "L+ %h/.config/i3/config - - - - ${./files/i3/config}"

  ];

  environment.systemPackages = with pkgs; [
    picom
    discord
    mullvad-browser
    Rocm.blender
  ];

  services.picom = {
    enable = true;
    backend = "glx";
    vSync = true; 
    fade = false;
    shadow = false;
    inactiveOpacity = 1.0;
    activeOpacity = 1.0;
    settings = {
      corner-radius = 1;
      blur = {
        method = "dual_kawase";
	strength = 1;
      };
    };
  };
}

