{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  
  hardware.opengl = {
    enable = true;
  };

  hardware.enableRedistributableFirmware = true; 

  hardware.amdgpu.opencl.enable = true;

  nixpkgs.config.rocmSupport = true;

  services.xserver.videoDrivers = [ "amdgpu" ];
}
