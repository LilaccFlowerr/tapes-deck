{
  description = "Tapes-Deck - The Official GUI for Tapes";

  nixConfig = {
    extra-substituters = [ "https://tapes.cachix.org" ];
    extra-trusted-public-keys = [ "tapes.cachix.org-1:7kG+f53cmbxxASjiOPF9il5CQbNOVtgm676ld0lwP7U=" ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    tapes = {
      url = "github:futurekismo-oss/tapes";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      tapes,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          tapes-deck = pkgs.callPackage ./packaging/nix/package.nix {
            tapes = tapes.packages.${system}.default;
          };
        in
        {
          default = tapes-deck;
          inherit tapes-deck;
        }
      );

      overlays = {
        default = final: prev: {
          tapes-deck = self.packages.${prev.stdenv.hostPlatform.system}.default;
        };
        tapes-deck = self.overlays.default;
      };
    };
}
