# redirector-flake

A Nix flake for [redirector](https://github.com/Adolar0042/redirector).

Supported platforms: `x86_64-linux`, `aarch64-linux`, `x86_64-darwin`,
`aarch64-darwin`.

## Prerequisites

Ensure you have Nix installed with flakes enabled.

## Quick Start

To quickly try out the application, run it directly from the flake:

```sh
nix run github:vipulog/redirector-flake#redirector
```

## Usage

Add the flake to your `flake.nix` inputs:

```nix
{
  inputs = {
    # ...
    redirector-flake.url = "github:vipulog/redirector-flake";
  };
}
```

### NixOS Module

Import the NixOS module and configure the service in your `configuration.nix`:

```nix
{
  imports = [ inputs.redirector-flake.nixosModules.default ];

  services.redirector = {
    enable = true;
    openFirewall = false;

    settings = {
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
    };
  };
}
```

### nix-darwin Module

Import the nix-darwin module and configure the service in your
`configuration.nix`:

```nix
{
  imports = [ inputs.redirector-flake.darwinModules.default ];

  services.redirector = {
    enable = true;

    settings = {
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
    };
  };
}
```

### Home Manager Module

Import the Home Manager module and configure the service in your `home.nix`
(supports systemd on Linux and launchd on Darwin):

```nix
{
  imports = [ inputs.redirector-flake.homeModules.default ];

  services.redirector = {
    enable = true;

    settings = {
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
    };
  };
}
```

### Binary Cache

To avoid building from source, you can optionally configure the provided Cachix
cache in your Nix settings:

```nix
nix.settings = {
  substituters = [ "https://redirector.cachix.org" ];
  trusted-public-keys = [ "redirector.cachix.org-1:lx9grKUxrkiq/H1qkIV/oEgRB9SmYGD2Yg37fHs6TlE=" ];
};
```
