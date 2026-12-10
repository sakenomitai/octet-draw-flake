# Octet Draw flake

Nix flake for [Octet Draw](https://github.com/SamChemMan/Octet-Draw) (x86_64-linux).

It repackages the official prebuilt `.deb` from the GitHub release. Automatically updates once a day.

## Try it
```
nix run github:sakenomitai/octet-draw-flake
```

## Install
Add the flake input to your flake
```nix
inputs.octet-draw = {
  url = "github:sakenomitai/octet-draw-flake";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

### As a module
```nix
imports = [ inputs.octet-draw.nixosModules.default ];
programs.octet-draw.enable = true;
```

### As a package
```nix
environment.systemPackages = [ inputs.octet-draw.packages.x86_64-linux.default ];
```

### As an overlay
```nix
nixpkgs.overlays = [ inputs.octet-draw.overlays.default ];
environment.systemPackages = [ pkgs.octet-draw ];
```
