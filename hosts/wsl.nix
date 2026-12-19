{ pkgs, ... }:
{
  # NixOS-WSL: https://nix-community.github.io/NixOS-WSL/
  # No hardware-configuration.nix or bootloader: the WSL VM and Microsoft's
  # kernel own the hardware, and the nixos-wsl module handles boot.
  wsl = {
    enable = true;
    defaultUser = "hik";

    # Don't append the Windows PATH, so Windows-side tools (Claude Code,
    # VS Code, ...) are not reachable from the study shell. Windows binaries
    # can still be run by full path, e.g. /mnt/c/Windows/explorer.exe .
    interop.includePath = false;
  };

  networking.hostName = "raion-wsl";
  # time.timeZone = "America/New_York"; # set yours; WSL defaults to UTC

  nixpkgs.config.allowUnfree = true; # codecrafters CLI is unfree

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "root" "hik" ];
  };

  # Let unpatched binaries (e.g. downloaded toolchains) find a loader.
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [ git vim wget curl ];

  # Set to the NixOS version of the installer image (NixOS-WSL 2611.x),
  # and never bump it afterwards.
  system.stateVersion = "26.11";
}
