{ ... }:

{
  imports = [ ./codex.nix ./opencode.nix ./mcp-nixos.nix ];

  home.stateVersion = "26.11";

  programs.bash.enable = true;

  programs.helix = {
    enable = true;
    settings.theme = "base16_terminal";
    settings.keys.insert.j.k = "normal_mode";
  };

  programs.yazi = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
  };
}
