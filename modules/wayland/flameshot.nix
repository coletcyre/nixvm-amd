{ pkgs, ... }:

{
  programs.flameshot.enable = true;

  services.flameshot = {
    enable = true;

    package = pkgs.flameshot.override {
      enableWlrSupport = true;
    };

    settings = {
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
  };
}
