{
  lib,
  moduleWithSystem,
  ...
}: {
  options.flake = {
    homeModules = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.deferredModule;
      default = {};
      description = "Home Manager modules.";
    };

    darwinModules = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.deferredModule;
      default = {};
      description = "nix-darwin modules.";
    };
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

    darwinModules = rec {
      default = redirector;

      redirector = moduleWithSystem (
        {self', ...}: {
          imports = [./_darwin.nix];

          services.redirector.package =
            lib.mkOptionDefault self'.packages.redirector;
        }
      );
    };
  };
}
