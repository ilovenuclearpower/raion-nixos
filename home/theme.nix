{ pkgs, wallpaper, ... }:
{
  # Stylix derives a base16 palette from the wallpaper. On WSL there is no
  # desktop, so only terminal targets are themed. Windows Terminal draws the
  # font itself: install Iosevka Nerd Font on Windows and select it there.
  stylix = {
    enable = true;
    autoEnable = false;
    image = wallpaper;
    polarity = "dark";

    fonts.monospace = {
      package = pkgs.nerd-fonts.iosevka;
      name = "Iosevka Nerd Font Mono";
    };

    targets = {
      nixvim = {
        enable = true;
        transparentBackground = {
          main = true;
          numberLine = true;
          signColumn = true;
        };
      };
      tmux.enable = true;
      bat.enable = true;
      btop.enable = true;
      fzf.enable = true;
      lazygit.enable = true;
    };
  };
}
