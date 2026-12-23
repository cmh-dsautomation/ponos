{ pkgs, ... }:

{
  programs.codex = {
    enable = true;
    enableMcpIntegration = true;
    settings = {
      model = "gpt-6.1-terra";
      model_reasoning_effort = "medium";
      tui = {
        screen_reader_detection_done = true;
        model_availability_nux."gpt-6.1-sol" = 4;
      };
      projects = {
        "/home/nixos/ponos".trust_level = "trusted";
        "/home/nixos/github/dsa-nirt-dotnet-template".trust_level = "trusted";
        "/mnt/c/Users/CalebHusovich/GitHub/academy".trust_level = "trusted";
        "/mnt/c/users/calebhusovich/github/academy".trust_level = "trusted";
        "/home/nixos/github/dsa-nirt-onboard-led-controller".trust_level = "trusted";
      };
    };
  };

  home.packages = [
    pkgs.bubblewrap
    pkgs.ripgrep
  ];
}
