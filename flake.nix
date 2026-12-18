{
  description = "NixOS WSL system";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    helix.url = "github:helix-editor/helix";
  };

  nixConfig = {
    extra-substituters = [ "https://helix.cachix.org" ];
    extra-trusted-public-keys = [ "helix.cachix.org-1:ejp9KQpR1FBI2onstMQ34yogDm4OgU2ru6lIwPvuCVs=" ];
  };

  outputs = { nixpkgs, nixos-wsl, home-manager, helix, ... }: {
    nixosConfigurations.wsl = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        nixos-wsl.nixosModules.default
        home-manager.nixosModules.home-manager

        ({ config, pkgs, ... }: {
          wsl.enable = true;
          wsl.defaultUser = "nixos";

          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.nixos = {
            imports = [ ./home.nix ];
            programs.helix.package = helix.packages.${pkgs.stdenv.hostPlatform.system}.default;
          };

          nix.settings.experimental-features = [
            "nix-command"
            "flakes"
          ];
          nix.settings.substituters = [ "https://helix.cachix.org" ];
          nix.settings.trusted-public-keys = [ "helix.cachix.org-1:ejp9KQpR1FBI2onstMQ34yogDm4OgU2ru6lIwPvuCVs=" ];

          environment.systemPackages = with pkgs; [
            git
            gh
            just
            lazygit
            nodejs
            opencode
            codex
            bubblewrap
          ];

          system.stateVersion = "26.11";
        })
      ];
    };
  };
}
