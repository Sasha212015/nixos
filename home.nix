{ pkgs, ... }:
{
  home.username = "oleks";
  home.homeDirectory = "/home/oleks";
  home.stateVersion = "26.05";

  programs.vscodium = {
    enable = true;
  };

  programs.caelestia = {
    enable = true;
  };

  programs.hyprland = {
    enable = true;
  };
}
