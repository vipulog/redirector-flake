{
  inputs,
  lib,
  ...
}: {
  perSystem = {pkgs, ...}: let
    manifest = (lib.importTOML (inputs.redirector + "/Cargo.toml")).package;
  in {
    packages = rec {
      default = redirector;

      redirector = pkgs.rustPlatform.buildRustPackage {
        pname = manifest.name;
        inherit (manifest) version;
        src = inputs.redirector;

        cargoLock = {
          lockFile = inputs.redirector + "/Cargo.lock";
        };

        meta = {
          inherit (manifest) description;
          homepage = "https://github.com/Adolar0042/redirector";
          license = lib.licenses.gpl3Only;
          mainProgram = manifest.name;
        };
      };
    };
  };
}
