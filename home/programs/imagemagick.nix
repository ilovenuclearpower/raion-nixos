{ config, pkgs, ... }:
{
  # Install ncspot from unstable
  home.packages = with pkgs; [
    pkgs.imagemagick
  ];
}
