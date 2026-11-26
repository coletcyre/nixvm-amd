{ config, pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
    pkgsRocm.blender
  ];

}
