{
  lib,
  pkgs,
  config,
  ...
}: let
  cfg = config.services.redirector;
  configFormat = pkgs.formats.toml {};
  configFile = configFormat.generate "config.toml" cfg.settings;
  inherit (pkgs.stdenv) hostPlatform;
in {
  options.services.redirector = {
    enable = lib.mkEnableOption "redirector";

    package = lib.mkOption {
      type = lib.types.package;
      description = "The redirector package to use.";
    };

    settings = lib.mkOption {
      type = configFormat.type;
      default = {};

      example = lib.literalExpression ''
        {
          port = 3000;
          bangs_url = "https://duckduckgo.com/bang.js";
          default_search = "https://www.qwant.com/?q={}";

          bangs = [
            {
              trigger = "gh";
              url_template = "https://github.com/search?q={{{s}}}";
              short_name = "GitHub";
              category = "Tech";
            }
          ];
        }
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [cfg.package];
    xdg.configFile."redirector/config.toml".source = configFile;

    systemd.user.services.redirector = lib.mkIf hostPlatform.isLinux {
      Unit = {
        Description = "redirector";
        After = ["network.target"];
        X-Restart-Triggers = [configFile];
      };

      Service = {
        ExecStart = "${lib.getExe cfg.package}";
        Restart = "on-failure";
      };

      Install.WantedBy = ["default.target"];
    };

    launchd.agents.redirector = lib.mkIf hostPlatform.isDarwin {
      enable = true;

      config = {
        ProgramArguments = [(lib.getExe cfg.package)];
        KeepAlive = true;
        RunAtLoad = true;

        EnvironmentVariables = {
          XDG_CONFIG_HOME = config.xdg.configHome;
        };
      };
    };
  };
}
