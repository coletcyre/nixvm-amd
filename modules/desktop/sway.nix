{ config, pkgs, ... }:

{

  # services.xserver.windowManager.sway.enable = true;

  systemd.user.tmpfiles.rules = [
    "d %h/.config/sway 0755 - - - -"

    "L+ %h/.config/sway/config - - - - ${./files/sway/config}"

  ];

  environment.systemPackages = with pkgs; [
    wl-clipboard
    mako
    alacritty
    grim
  ];

  services.gnome.gnome-keyring.enable = true;

  services.flameshot = {
    enable = true;
    settings = {
      useGrimAdapter = true;
      disableGrimWarning = true;
    };
  };

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };
  
  # xwayland if problems arise where xorg wins
  # programs.xwayland.enable = true;
}
