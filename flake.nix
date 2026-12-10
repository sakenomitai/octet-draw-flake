{
  description = "Octet Draw - free, open-source chemical drawing (repackaged official release)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      # Upstream only publishes Linux builds for x86_64.
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = {
        octet-draw = pkgs.callPackage ./package.nix { };
        default = self.packages.${system}.octet-draw;
      };

      apps.${system}.default = {
        type = "app";
        program = "${self.packages.${system}.octet-draw}/bin/octet";
        meta.description = "Run Octet Draw";
      };

      # For use in a NixOS configuration:
      # imports = [ octet-draw.nixosModules.default ];
      # programs.octet-draw.enable = true;
      nixosModules.default =
        { config, lib, ... }:
        {
          options.programs.octet-draw.enable = lib.mkEnableOption "Octet Draw";
          config = lib.mkIf config.programs.octet-draw.enable {
            environment.systemPackages = [ self.packages.${system}.octet-draw ];
          };
        };

      overlays.default = final: prev: {
        octet-draw = final.callPackage ./package.nix { };
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
