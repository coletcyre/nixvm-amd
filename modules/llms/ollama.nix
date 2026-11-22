{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ollama
  ];

  services.ollama = {
    enable = true;
    acceleration = "rocm";
    loadModels = [ "ornith-1.5:9b" ];
  };
}
