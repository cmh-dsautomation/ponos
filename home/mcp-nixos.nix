{ lib, pkgs, ... }:

{
  programs.mcp = {
    enable = true;
    servers.mcp-nixos.command = lib.getExe pkgs.mcp-nixos;
  };
}
