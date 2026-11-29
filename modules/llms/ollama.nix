{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ollama-rocm
  ];

  services.ollama = {
    enable = true;
    package = pkgs.ollama-rocm;
    OLLAMA_HOST = "0.0.0.0";
    # host = "0.0.0.0";
    port = 11434;
    openFirewall = true;
    loadModels = [ "ornith-1.5:9b" ];
  };
}
