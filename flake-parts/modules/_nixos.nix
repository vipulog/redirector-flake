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

  options.services.redirector.openFirewall = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Whether to open the firewall port for redirector.";
  };

  config = lib.mkIf cfg.enable {
    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
      (cfg.settings.port or 3000)
    ];

    systemd.services.redirector = {
      description = "redirector";
      after = ["network-online.target"];
      wants = ["network-online.target"];
      wantedBy = ["multi-user.target"];
      restartTriggers = [configFile];

      environment.XDG_CONFIG_HOME = xdgConfigDir;

      serviceConfig = {
        ExecStart = lib.getExe cfg.package;
        Restart = "on-failure";
        DynamicUser = true;
        NoNewPrivileges = true;
        ProtectHome = true;
      };
    };
  };
}
