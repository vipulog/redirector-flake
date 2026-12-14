{
  lib,
  pkgs,
  ...
}: let
  configFormat = pkgs.formats.toml {};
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
      description = "Configuration written to {file}`config.toml`.";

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
}
