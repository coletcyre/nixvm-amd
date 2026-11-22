{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ollama-rocm
  ];

  services.ollama = {
    package = pkgs.ollama-rocm;
    enable = true;
    port = 11434;
    loadModels = [ "ornith-1.5:9b" ];
  };
}
