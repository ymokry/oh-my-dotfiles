#!/usr/bin/env bash

# Reload config
bind R source-file ~/.config/tmux/tmux.conf \; display-message "tmux config reloaded"

# Move around panes
unbind Left
bind -r h select-pane -L
unbind Down
bind -r j select-pane -D
unbind Up
bind -r k select-pane -U
unbind Right
bind -r l select-pane -R

# Split horizontally in CWD
unbind %
bind \\ split-window -h -c "#{pane_current_path}"

# Split vertically in CWD
unbind \"
bind - split-window -v -c "#{pane_current_path}"

# Preserve tmux defaults clobbered by pane navigation and split bindings
bind C-l last-window
bind C-d delete-buffer

# New window in CWD
bind c new-window -c "#{pane_current_path}"

# Vi-style text selection
bind -T copy-mode-vi v send-keys -X begin-selection
