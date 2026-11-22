{ pkgs, modulesPath, ... }:

{
  imports = [
    "${modulesPath}/profiles/qemu-guest.nix"
  ];

  services.qemuGuest.enable = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;
}
