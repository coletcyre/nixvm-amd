{ pkgs, ... }:

{
  # Desktop Stuff
  environment.systemPackages = with pkgs; [
    xvfb  
    i3 
    i3status 
    i3lock 
    dmenu 
    feh
    xhost
    xwallpaper
    pavucontrol
    xclip
    rofi
    usbutils
    v4l-utils
    xorg.xset 
    flatpak
    thunar
    # (pkgs.sddm-astronaut.override {
    #   themeConfig = {
    #     # Background = "${../../wallpapers/gyre-kneeling-virtuvian-wide.jpg}";
    #     ScreenWidth = "3840";
    #     ScreenHeight = "1080";
    #     FormPosition = "right";
    #   };
    # })
  ];

  services.flatpak.enable = true;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  services.xserver = {
    enable = true;
    videoDrivers = [ "amdgpu" ];
    
    xkb = {
      layout = "us";
      variant = "";
    };

    windowManager.i3 = {
      enable = true;
    };
    displayManager = {
      autoLogin = {
        enable = true;
        user = "airah";
  
      };
      lightdm = {
        enable = true;
        greeter.enable = true;
        greeters.gtk.enable = true;
      };
    };
  };

  services.displayManager.defaultSession = "none+i3";

  security.rtkit.enable = true;
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber = {
      enable = true;
      configPackages = [
        (pkgs.writeTextDir "share/wireplumber/main.lua.d/51-bluez-config.lua" ''
          bluez_monitor.rules = {
            {
              matches = {
                {
                  { "device.name", "matches", "bluez_card.*" },
                },
              },
              apply_properties = {
                ["bluez5.enable-sbc-xq"] = true,
                ["bluez5.enable-aac"] = true,
                ["bluez5.enable-aptx"] = true,
                ["bluez5.enable-aptx-hd"] = true,
                ["bluez5.enable-ldac"] = true,
                ["bluez5.roles"] = { "a2dp_sink", "a2dp_source" },
                ["bluez5.hfphsp-backend"] = "none",
              },
            },
          }
        '')
      ];
    };  
  };
}
