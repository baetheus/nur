{ ... }: {
  flake.templates = {
    # Simple nix flake with devShell
    simple = {
      path = ./simple;
      description = "nix flake new -t github:baetheus/.nix#simple .";
    };
    # A nix flake to setup a xetex with plaintex environment
    xetex = {
      path = ./xetex;
      description = "nix flake new -t github:baetheus/.nix#xetex .";
    };
    # A nix flake setup for rust
    rust = {
      path = ./rust;
      description = "nix flake new -t github:baetheus/.nix#rust .";
    };
  };
}
