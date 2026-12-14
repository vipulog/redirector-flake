{
  description = "A simple tool to redirect web searches using DuckDuckGo bangs.";

  outputs = inputs @ {flake-parts, ...}: (
    flake-parts.lib.mkFlake {inherit inputs;} (
      inputs.import-tree.matchNot "/dev/.*" ./flake-parts
    )
  );

  nixConfig = {
    extra-substituters = ["https://redirector.cachix.org"];

    extra-trusted-public-keys = [
      "redirector.cachix.org-1:lx9grKUxrkiq/H1qkIV/oEgRB9SmYGD2Yg37fHs6TlE="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    import-tree.url = "github:denful/import-tree";

    redirector = {
      url = "github:Adolar0042/redirector";
      flake = false;
    };
  };
}
