{
  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;

    cli = {
      "$schema" = "https://opencode.ai/v2/cli.json";
      theme.name = "system";
      animations = true;
      session.sidebar = "auto";
      scroll.speed = 3;
    };

    settings.agents = {
      # plan.color = "#00e8c6";
      # build.color = "#ee5d43";
    };
  };
}
