{ self, ... }:
{
  flake.modules.nixos.brandon =
    { config, pkgs, ... }:
    let
      brandon = config.aspects.users.brandon;
    in
    {
      # Set brandon's user data via the aspect (aspects module imported via base)
      aspects.users.brandon = {
        username = "brandon";
        name = "Brandon Blaylock";
        email = "brandon@null.pub";
        signingkey = "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL7W3Bg5SHwsLQqOjL3lQWf2F9zqY19g9MusuKXi93VtAAAAC3NzaDpkZWZhdWx0 ssh:default";
        keys = [
          # Keychain Yubkey A
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIAetuhFZ8SCOLnYdfZOCFTQLzIh3a25WX991X5aWem5eAAAAC3NzaDpkZWZhdWx0 brandon@null.pub"
          # Folder Yubikey B
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIO1pi4MnWUTF2w9GBbxk7F5uuYmt+uRA7gKMGuKqeQe3AAAAC3NzaDpkZWZhdWx0 brandon@null.pub"
          # Laptop Yubikey C
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL7W3Bg5SHwsLQqOjL3lQWf2F9zqY19g9MusuKXi93VtAAAAC3NzaDpkZWZhdWx0 brandon@null.pub"
          # Laptop Yubikey D (usb-a)
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIDwEYMAuTRDm6/6GMuHR6EtjXuHeJP0d0IOY+teERvrAAAAAC3NzaDpicmFuZG9u brandon@null.pub"
        ];
      };

      # Add brandon to the default group
      aspects.groups.default = [ "brandon" ];

      # Use the aspect data
      home-manager.users."${brandon.username}" = self.homeModules.brandon;
      programs.zsh.enable = true;
      age.secrets.brandon-password.file = ../../secrets/brandon-password.age;
      users.users."${brandon.username}" = {
        shell = pkgs.zsh;
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        openssh.authorizedKeys.keys = brandon.keys;
        hashedPasswordFile = config.age.secrets.brandon-password.path;
      };
    };

  flake.modules.nixos.brandon-desktop =
    { config, pkgs, ... }:
    let
      brandon = config.aspects.users.brandon;
    in
    {
      imports = [
        self.modules.nixos.brandon
      ];
      users.users."${brandon.username}" = {
        extraGroups = [ "networkmanager" ];
      };
      home-manager.users."${brandon.username}" = {
        # home.packages = with pkgs; [ ];
        # Foot Terminal
        programs.foot.enable = true;
      };
    };

  flake.modules.darwin.brandon =
    { config, pkgs, ... }:
    let
      brandon = config.aspects.users.brandon;
    in
    {
      # Set brandon's user data via the aspect (aspects module imported via base)
      aspects.users.brandon = {
        username = "brandon";
        name = "Brandon Blaylock";
        email = "brandon@null.pub";
        signingkey = "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL7W3Bg5SHwsLQqOjL3lQWf2F9zqY19g9MusuKXi93VtAAAAC3NzaDpkZWZhdWx0 ssh:default";
        keys = [
          # Keychain Yubkey A
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIAetuhFZ8SCOLnYdfZOCFTQLzIh3a25WX991X5aWem5eAAAAC3NzaDpkZWZhdWx0 brandon@rosalind"
          # Folder Yubikey B
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIO1pi4MnWUTF2w9GBbxk7F5uuYmt+uRA7gKMGuKqeQe3AAAAC3NzaDpkZWZhdWx0 brandon@rosalind"
          # Laptop Yubikey C
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL7W3Bg5SHwsLQqOjL3lQWf2F9zqY19g9MusuKXi93VtAAAAC3NzaDpkZWZhdWx0 brandon@rosalind"
          # Laptop Yubikey D (usb-a)
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIDwEYMAuTRDm6/6GMuHR6EtjXuHeJP0d0IOY+teERvrAAAAAC3NzaDpicmFuZG9u brandon@null.pub"
        ];
      };

      # Add brandon to the default group
      aspects.groups.default = [ "brandon" ];

      home-manager.users."${brandon.username}" = self.homeModules.brandon;
      programs.zsh.enable = true;
      users.users."${brandon.username}" = {
        shell = pkgs.zsh;
        home = "/Users/${brandon.username}";
      };
    };

  flake.homeModules.syncthing =
    { pkgs, ... }:
    {
      services.syncthing = {
        enable = true;
        overrideFolders = true;
        overrideDevices = true;

        settings.devices = {
          "grace" = {
            id = "D3MNZMJ-ZG3FTL7-2PS5ECG-A2VLNH4-OCUCL5U-5S4CB3X-IDR5BNT-UZPSNQ4";
            addresses = [ "tcp://grace:22000" ];
          };
          "rosalind" = {
            id = "FIFUNFL-3QFVW3N-5P7XESL-Q7JZF4S-55B7TTY-2KG57S5-5JYAZVE-KHDOGAW";
            addresses = [ "tcp://rosalind:22000" ];
          };
          "amelia" = {
            id = "WWJUGAT-KNOZ3G7-OUNUYWL-VJNGMSF-4UFXGKU-J3WAXAQ-EMNNI3A-HALGUQ3";
            addresses = [ "tcp://amelia:22000" ];
          };
          "toph" = {
            id = "O3P6QSJ-WAZ7LOO-IHPRN2Q-XWW5XL5-YEOGMG4-MEUZIUQ-URQMTMO-YERA3QJ";
            addresses = [ "tcp://toph:22000" ];
          };
        };

        settings.folders = {
          "share" = {
            id = "xa7yg-wn5qo";
            path = if pkgs.stdenv.isDarwin then "/Users/brandon/share" else "/home/brandon/share";
            devices = [
              "rosalind"
              "amelia"
              "grace"
              "toph"
            ];
          };
        };
      };
    };

  flake.homeModules.brandon =
    { config, pkgs, ... }:
    let
      brandon = config.aspects.users.brandon;
    in
    {
      imports = [
        self.homeModules.syncthing
        self.modules.generic.aspects
      ];

      # Set brandon's user data via the aspect
      aspects.users.brandon = {
        username = "brandon";
        name = "Brandon Blaylock";
        email = "brandon@null.pub";
        signingkey = "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL7W3Bg5SHwsLQqOjL3lQWf2F9zqY19g9MusuKXi93VtAAAAC3NzaDpkZWZhdWx0 ssh:default";
        keys = [
          # Keychain Yubkey A
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIAetuhFZ8SCOLnYdfZOCFTQLzIh3a25WX991X5aWem5eAAAAC3NzaDpkZWZhdWx0 brandon@rosalind"
          # Folder Yubikey B
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIO1pi4MnWUTF2w9GBbxk7F5uuYmt+uRA7gKMGuKqeQe3AAAAC3NzaDpkZWZhdWx0 brandon@rosalind"
          # Laptop Yubikey C
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIL7W3Bg5SHwsLQqOjL3lQWf2F9zqY19g9MusuKXi93VtAAAAC3NzaDpkZWZhdWx0 brandon@rosalind"
          # Laptop Yubikey D (usb-a)
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIDwEYMAuTRDm6/6GMuHR6EtjXuHeJP0d0IOY+teERvrAAAAAC3NzaDpicmFuZG9u brandon@null.pub"
        ];
      };

      # Add brandon to the default group
      aspects.groups.default = [ "brandon" ];

      home = {
        inherit (brandon) username;
        stateVersion = "25.11";
        sessionVariables = {
          EDITOR = "vim";
        };
        packages = with pkgs; [
          zsh-completions # For completions
        ];
      };

      # home-manager
      programs.home-manager.enable = true;

      # direnv
      programs.direnv.enable = true;
      programs.direnv.nix-direnv.enable = true;

      # zsh
      programs.zsh = {
        enable = true;
        defaultKeymap = "viins"; # Use vi for insert mode
        initContent = ''
          PROMPT="%n@%B%m%b %# "
          RPROMPT="%~"
          COLORTERM=1
        '';

        envExtra = "eval \"$(direnv hook zsh)\"";

        shellAliases = {
          ll = "ls -alhG --color=always"; # Pretty ll
          vi = "vim"; # Prefer vim
          new = "nix flake new -t"; # Quicker templates
          sw =
            if pkgs.stdenv.isDarwin then
              "sudo darwin-rebuild switch --flake github:baetheus/nur"
            else
              "nixos-rebuild switch --sudo --flake github:baetheus/nur";
        };

        history = {
          share = true;
          ignoreDups = true;
          path = "$ZDOTDIR/.zsh_history";
        };

        enableCompletion = true;
        syntaxHighlighting.enable = true;
      };

      # vim
      programs.vim = {
        enable = true;
        plugins = with pkgs; [
          # Generic Plugins
          vimPlugins.vim-unimpaired
          vimPlugins.vim-commentary
          # vimPlugins.vim-noctu
          vimPlugins.vim-surround

          # Life Plugins
          vimPlugins.vim-ledger

          # Programming Plugins
          vimPlugins.vim-lsp
          vimPlugins.vim-lsp-settings
          vimPlugins.asyncomplete-vim
          vimPlugins.asyncomplete-lsp-vim
        ];
        extraConfig = builtins.readFile ./vimrc;
      };

      # git
      programs.git = {
        enable = true;
        settings = {
          user.email = brandon.email;
          user.name = brandon.name;
          alias.ll = "log --oneline";
          init.defaultBranch = "main";
        };
        ignores = [
          "*.DS_Store"
          "*~"
          "*.swp"
          ".direnv"
        ];
      };

      # jujutsu
      programs.jujutsu = {
        enable = true;
        package = pkgs.jujutsu;
        settings = {
          ui.pager = "less -FRXK --mouse";
          user.name = brandon.name;
          user.email = brandon.email;
          # signing = {
          #   behavior = "drop";
          #   backend = "ssh";
          # };
          # git.sign-on-push = true;

          aliases = {
            dlog = [
              "log"
              "-r"
            ];
            l = [
              "log"
              "-r"
              "(trunk()..@):: | (trunk()..@)-"
            ];
            fresh = [
              "new"
              "trunk()"
            ];
            tug = [
              "bookmark"
              "move"
              "--from"
              "closest_bookmark(@)"
              "--to"
              "closest_pushable(@)"
            ];
          };

          "revset-aliases" = {
            "closest_bookmark(to)" = "heads(::to & bookmarks())";
            "closest_pushable(to)" =
              "heads(::to & mutable() & ~description(exact:\"\") & (~empty() | merges()))";
            "desc(x)" = "description(x)";
            "pending()" = ".. ~ ::tags() ~ ::remote_bookmarks() ~ @ ~ private()";
            "private()" =
              "description(glob:'wip:*') | \
            description(glob:'private:*') | \
            description(glob:'WIP:*') | \
            description(glob:'PRIVATE:*') | \
            conflicts() | \
            (empty() ~ merges()) | \
            description('substring-i:\"DO NOT MAIL\"')";
          };
        };
      };

    };

}
