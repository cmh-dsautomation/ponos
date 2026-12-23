{ pkgs, ... }:

{
  wsl.enable = true;
  wsl.defaultUser = "nixos";

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.substituters = [ "https://helix.cachix.org" ];
  nix.settings.trusted-public-keys = [ "helix.cachix.org-1:ejp9KQpR1FBI2onstMQ34yogDm4OgU2ru6lIwPvuCVs=" ];

  environment.systemPackages = with pkgs; [ git gh just nodejs ];
  environment.variables = {
    EDITOR = "hx";
    VISUAL = "hx";
  };

  system.stateVersion = "26.11";
}
