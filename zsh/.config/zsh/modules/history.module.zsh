# History (persistent state, not disposable cache)
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
[[ -d "${HISTFILE:h}" ]] || mkdir -p -- "${HISTFILE:h}"
# Size
HISTSIZE=10000
SAVEHIST="$HISTSIZE"

# Append commands instead of overriding
setopt appendhistory
# Share commands history across sessions
setopt sharehistory
# Space prefixed commands are ignored
setopt hist_ignore_space
# Save no duplicates
setopt hist_ignore_all_dups
setopt hist_ignore_dups
setopt hist_save_no_dups
# Find no duplicates
setopt hist_find_no_dups

# Less history
export LESSHISTFILE="$XDG_CACHE_HOME/zsh/.lesshst"
