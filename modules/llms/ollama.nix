{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ollama-rocm
  ];

  services.ollama = {
    enable = true;
    acceleration = true;
    loadModels = [ "ornith-1.5:9b" ];
  };
}
