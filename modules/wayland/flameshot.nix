{ pkgs, ... }:

let
  flameshot = pkgs.flameshot.override { enableWlrSupport = true; };

  iniFormat = pkgs.formats.ini { };

  flameshotIni = iniFormat.generate "flameshot.ini" {
    General = {
      showStartupLaunchMessage = false;
      savePath = "/home/airah/Pictures/Screenshots";
      savePathFixed = true;
      saveAsFileExtension = ".jpg";
      filenamePattern = "%F_%H-%M";
      drawThickness = 1;
      copyPathAfterSave = true;

      useGrimAdapter = true;
    };
  };
in

{

  environment.systemPackages = [ flameshot ];

  environment.etc."xdg/flameshot/flameshot.ini".source = flameshotIni;

  systemd.user.services.flameshot = {
    description = "In x11 you just install flameshot and run it";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${flameshot}/bin/flameshot";
      Restart = "on-failure";
    };
  };
}
