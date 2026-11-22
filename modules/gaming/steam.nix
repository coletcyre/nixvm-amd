{ pkgs, lib, config, ... }:

# let
#   cfg = config.steam;
# in

{
  # options.sunshine = {
  #   enable = lib.mkEnableOption "Steam Mod";
  # };
  environment.systemPackages = with pkgs; [
      steam
        steamtinkerlaunch
        steam-tui
    ];

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    package = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [
        libXcursor
        libXi
        libXinerama
        libXScrnSaver
        libpng
        libpulseaudio
        libvorbis
        stdenv.cc.cc.lib
        libkrb5
        keyutils
      ];
    };

  # config = lib.mkIf cfg.enable {
  #   environment.systemPackages = with pkgs; [
  #     steam
  #       steam-unrwapped
  #       steamtinkerlaunch
  #       steam-tui
  #   ];
  # };
  #
  # programs.steam = {
  #   enable = true;
  #   remotePlay.openFirewall = true;
  #   localNetworkGameTransfer.openFirewall = true;
  #   extraCompatPackages = with pkgs; [
  #     proton-ge-bin
  #   ];
  #   package = pkgs.steam.override {
  #     extraPkgs = pkgs: with pkgs; [
  #       libXcursor
  #       libXi
  #       libXinerama
  #       libXScrnSaver
  #       libpng
  #       libpulseaudio
  #       libvorbis
  #       stdenv.cc.cc.lib
  #       libkrb5
  #       keyutils
  #     ];
  #   };
  };

  # Add deadlock mod manager, vortex mod manager

}
