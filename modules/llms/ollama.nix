{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ollama-rocm
  ];

  services.ollama = {
    package = pkgs.ollama-rocm;
    host = "0.0.0.0";
    enable = true;
    port = 11434;
    loadModels = [ "ornith-1.5:9b" ];
  };
}
