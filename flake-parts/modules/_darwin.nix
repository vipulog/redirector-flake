{
  lib,
  pkgs,
  config,
  ...
}: let
  cfg = config.services.redirector;
  configFormat = pkgs.formats.toml {};
  configFile = configFormat.generate "config.toml" cfg.settings;

  xdgConfigDir = pkgs.linkFarm "redirector-config" [
    {
      name = "redirector/config.toml";
      path = configFile;
    }
  ];
in {
  imports = [./_common.nix];

  config = lib.mkIf cfg.enable {
    launchd.daemons.redirector.serviceConfig = {
      ProgramArguments = [(lib.getExe cfg.package)];
      KeepAlive = true;
      RunAtLoad = true;
      UserName = "nobody";

      EnvironmentVariables = {
        XDG_CONFIG_HOME = "${xdgConfigDir}";
      };
    };
  };
}
