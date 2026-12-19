{ config, pkgs, ... }:
{
  imports = [
    ./home/programs/nvim.nix
    ./home/programs/tmux.nix
    ./home/development.nix
    ./home/theme.nix
  ];

  home.username = "hik";
  home.homeDirectory = "/home/hik";
  home.stateVersion = "26.11";

  home.sessionVariables = {
    EDITOR = "nvim";
    COLORTERM = "truecolor";
  };

  programs.home-manager.enable = true;
  programs.btop.enable = true;

  home.packages = with pkgs; [
    tree
    fastfetch
    (pkgs.callPackage ./packages/codecrafters { })
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "hik";
      user.email = "burrito@aboveaverage.space";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
      diff.tool = "nvim";
      merge.tool = "nvim";
      alias = {
        st = "status";
        co = "checkout";
        br = "branch";
        ci = "commit";
        lg = "log --oneline --graph --decorate";
      };
    };
  };

  programs.bash.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.fzf.enable = true;
  programs.bat.enable = true;
}
