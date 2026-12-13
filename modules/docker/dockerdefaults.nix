{ pkgs, ... }:
{

  # environment.systemPackages = with pkgs [
  #   docker
  # ];
  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      data-root = "/mnt/sharedstorage/docker";
      features.containerd-snapshotter = false; # keeps images inside data-root
    };
  };
  systemd.services.docker.unitConfig.RequiresMountsFor = "/mnt/sharedstorage";
  users.users.airah.extraGroups = [ "docker" ]; 

}
