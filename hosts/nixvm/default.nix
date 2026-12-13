{ config, pkgs, inputs, lib, ... }:

{

  imports = [ 
    ../../hardware-configuration.nix 
    ../../modules/gaming/default.nix
    ../../modules/hardware/default.nix
    ../../modules/desktop/default.nix
    ../../modules/llms/ollama.nix
    ../../modules/llms/open-webui.nix
    ../../modules/docker/dockerdefaults.nix
  ];

  # steam.enable = true;
  # sunshine.enable = true;

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  nixpkgs.config.allowUnfree = true;

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = lib.mkDefault "prohibit-password";
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
    };
  };

  # system.nssModules = lib.mkForce [];
  
  services.tailscale.enable = lib.mkDefault true; 

  users.users.root.shell = lib.mkForce pkgs.bashInteractive;
  users.users.root = {
    isSystemUser = true;
    description = lib.mkForce "NixVM Gaming/LLM Admin";
    group = "root";
    extraGroups = [ "wheel" "networkmanager" ]; 
    openssh.authorizedKeys.keys = [
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIHxe14xZZgBWbRfH6wIegTljvyWBcCqV141BcOxMkDsHAAAADHNzaDpjdGMteXViaQ== ctc-yubi"
    ];
  };
  users.groups.root= {}; 

  users.users.airah = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ]; 
    openssh.authorizedKeys.keys = [
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIHxe14xZZgBWbRfH6wIegTljvyWBcCqV141BcOxMkDsHAAAADHNzaDpjdGMteXViaQ== ctc-yubi"
    ];
    packages = with pkgs; [
      alacritty
    ];
  };
  users.groups.airah= {};

  environment.systemPackages = with pkgs; [
    neovim
    wget
    curl
    git
    ripgrep
    htop
    btop
    iotop
    tmux
    ncdu
    pciutils
    magic-wormhole
    usbutils
    sqlite 
    nvtopPackages.amd
  ];

  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];
    
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    settings.auto-optimise-store = true;
  };

  time.timeZone = "America/Edmonton";
  i18n.defaultLocale = "en_CA.UTF-8";

  networking = {
    hostName = "NixVMAMD";  
    interfaces.eno1.ipv4.addresses = [{
      address = "10.0.0.178";
      prefixLength = 24;
    }];
    defaultGateway = "10.0.0.2";
    nameservers = [ "10.0.0.11" "1.1.1.1" "8.8.8.8" ];
  };

  networking.networkmanager.enable = true;

  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "tailscale0" ];
    allowedTCPPorts = [ 22 47984 47989 47990 48010 9100 9090 ];
    allowedUDPPorts = [ 
      config.services.tailscale.port 
    ];
    allowedUDPPortRanges = [
      { from = 47998; to = 48000; }
      { from = 8000; to = 8010; }
    ];
  };

  system.stateVersion = "26.05"; 
}


