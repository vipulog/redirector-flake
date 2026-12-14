{
  lib,
  moduleWithSystem,
  ...
}: {
  options.flake.homeModules = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = {};
    description = "Home Manager modules.";
  };

  config.flake = {
    homeModules = rec {
      default = redirector;

      redirector = moduleWithSystem (
        {self', ...}: {
          imports = [./_home.nix];

          services.redirector.package =
            lib.mkOptionDefault self'.packages.redirector;
        }
      );
    };

    nixosModules = rec {
      default = redirector;

      redirector = moduleWithSystem (
        {self', ...}: {
          imports = [./_nixos.nix];

          services.redirector.package =
            lib.mkOptionDefault self'.packages.redirector;
        }
      );
    };
  };
}
