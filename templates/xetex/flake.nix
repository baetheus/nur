{
  description = "Minimal plain XeTeX environment";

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

          tex = pkgs.texlive.withPackages (ps: [
            ps.scheme-minimal
            ps.xetex
          ]);

          build = (
            mkScript "build" ''
              files=("$@")
              [ ''${#files[@]} -eq 0 ] && files=(*.tex)
              for f in "''${files[@]}"; do
                xetex -interaction=nonstopmode "$f" || exit 1
              done
            ''
          );
        in
        {
          devShells.default = pkgs.mkShell {
            packages = [
              pkgs.nil
              tex
              build
            ];
          };
        };
    };
}
