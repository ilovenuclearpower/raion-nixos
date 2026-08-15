{ pkgs, ... }:
{
  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";
    shell = "${pkgs.bash}/bin/bash";
    escapeTime = 0;
    baseIndex = 1;
    keyMode = "vi";
    mouse = true;
    historyLimit = 50000;

    extraConfig = ''
      # True color support
      set -ag terminal-overrides ",xterm-256color:RGB"

      # Split panes with | and -
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      unbind '"'
      unbind %

      # New windows keep current path
      bind c new-window -c "#{pane_current_path}"

      # Vi-style pane navigation
      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R

      # Resize panes with Alt+hjkl (no prefix needed)
      bind -n M-h resize-pane -L 2
      bind -n M-j resize-pane -D 2
      bind -n M-k resize-pane -U 2
      bind -n M-l resize-pane -R 2

      # Reload config
      bind r source-file ~/.config/tmux/tmux.conf \; display "Config reloaded"

      # Status bar
      set -g status-position bottom
      set -g status-style "bg=#1e1e2e,fg=#cdd6f4"
      set -g status-left "#[fg=#89b4fa,bold] #S "
      set -g status-right "#[fg=#a6adc8] %H:%M "
      set -g status-left-length 20

      # Window status
      set -g window-status-format "#[fg=#6c7086] #I:#W "
      set -g window-status-current-format "#[fg=#89b4fa,bold] #I:#W "

      # Pane borders
      set -g pane-border-style "fg=#313244"
      set -g pane-active-border-style "fg=#89b4fa"
    '';
  };
}
