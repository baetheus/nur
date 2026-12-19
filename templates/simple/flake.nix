{
  description = "CHANGE ME";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";

    nixpkgs-stable.url = "github:nixos/nixpkgs/release-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixpkgs.follows = "nixpkgs-stable";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      perSystem =
        { pkgs, ... }:
        let
          mkScript = pkgs.writeShellScriptBin;
        in
        {
          devShells.default = pkgs.mkShell {
            packages = [
              # Insert packages here

              # Insert shell aliases here
              (mkScript "hello" "echo $MY_ENV")
            ];

            shellHook = ''
              export MY_ENV="world"
            '';
          };
        };
    };
}
