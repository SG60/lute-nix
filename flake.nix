{
  description = "Lute v3 - Learning Using Texts";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = pkgs.callPackage ./lute3.nix { };
        packages.lute3 = self.packages.${system}.default;
        packages.lute3-wrapped = self.packages.${system}.default;

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            python3
            python3Packages.pip
            python3Packages.virtualenv
          ];
        };

        apps.default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/lute";
        };
      }
    );
}
