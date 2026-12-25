{
  description = "Nodejs LTS flake for use with direnv.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11"; # Adjust nixpkgs as desired, either to a different version or nixpkgs-unstable.
  };

  outputs =
    { self, nixpkgs }:
    let
      inherit (nixpkgs) lib;

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      forAllSystems = f: lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

    in
    {
      devShells = forAllSystems (
        pkgs:
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.nodejs_26
            ];
          };
        }
      );
    };
}
