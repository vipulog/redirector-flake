{
  lib,
  inputs,
  moduleWithSystem,
  ...
}: {
  imports = [inputs.home-manager.flakeModules.home-manager];

  flake.homeModules = rec {
    default = redirector;

    redirector = moduleWithSystem (
      {self', ...}: {
        imports = [./_home.nix];
        services.redirector.package = lib.mkOptionDefault self'.packages.redirector;
      }
    );
  };
}
