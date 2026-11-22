{ pkgs, lib, config, ... }:

# let
#   cfg = config.sunshine;
# in

{
  # options.sunshine = {
  #   enable = lib.mkEnableOption "Sunshine Mod";
  # };

    environment.systemPackages = with pkgs; [
      sunshine
    ];

  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true; 
    openFirewall = true; 
  };

  # config = lib.mkIf cfg.enable {
  #   environment.systemPackages = with pkgs; [
  #     sunshine
  #   ];
  # };
  #
  # services.sunshine = {
  #   enable = true;
  #   autoStart = true;
  #   capSysAdmin = true; 
  #   openFirewall = true; 
  # };
}

