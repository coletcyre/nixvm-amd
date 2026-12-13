{ pkgs, ... }:

{
  services.open-webui = {
    enable = true;
    package = pkgs.open-webui;
    port = 8080;
    host = "0.0.0.0";
    openFirewall = true;
    environment = {
      OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
      WEBUI_AUTH = "True";
      ANONYMIZED_TELEMETRY = "False";
      DO_NOT_TRACK = "True";
      SCARF_NO_ANALYTICS = "True";
    };
    stateDir = "/var/lib/open-webui";
  };
}
