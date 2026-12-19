{ pkgs, ... }:
{
  # Starter tmux config: replace with your own if you have one.
  programs.tmux = {
    enable = true;
    prefix = "C-a";
    baseIndex = 1;
    escapeTime = 0;        # no lag on <Esc> in nvim
    historyLimit = 50000;
    keyMode = "vi";
    mouse = true;
    terminal = "tmux-256color";
    focusEvents = true;    # lets nvim autoread on focus

    plugins = with pkgs.tmuxPlugins; [
      vim-tmux-navigator   # C-h/j/k/l across nvim splits and tmux panes
      yank
    ];

    extraConfig = ''
      set -as terminal-features ",xterm-256color:RGB"
      set -g renumber-windows on

      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"
      bind r source-file ~/.config/tmux/tmux.conf \; display "reloaded"

      bind -T copy-mode-vi v send -X begin-selection
    '';
  };
}
