#!/usr/bin/env bash

# Reload config
bind -N "reload config" R source-file ~/.config/tmux/tmux.conf \; display-message "tmux config reloaded"

# Move around panes
unbind Left
bind -r -N "select pane left" h select-pane -L
unbind Down
bind -r -N "select pane down" j select-pane -D
unbind Up
bind -r -N "select pane up" k select-pane -U
unbind Right
bind -r -N "select pane right" l select-pane -R

# Split horizontally in CWD
unbind %
bind -N "split pane right" \\ split-window -h -c "#{pane_current_path}"

# Split vertically in CWD
unbind \"
bind -N "split pane down" - split-window -v -c "#{pane_current_path}"

# Preserve tmux defaults clobbered by pane navigation and split bindings
bind -N "last window" C-l last-window
bind -N "delete buffer" C-d delete-buffer

# New window in CWD
bind -N "new window" c new-window -c "#{pane_current_path}"

# Vi-style text selection
bind -T copy-mode-vi -N "begin selection" v send-keys -X begin-selection
