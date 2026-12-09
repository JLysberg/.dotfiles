# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
# /etc/omarchy.conf is written by omarchy-dev-link. When absent, force the
# package default instead of preserving a stale inherited dev-link value before
# we decide which rc file to source.
if [[ -f /etc/omarchy.conf ]]; then
  source /etc/omarchy.conf
  export OMARCHY_PATH="${OMARCHY_PATH:-/usr/share/omarchy}"
else
  export OMARCHY_PATH=/usr/share/omarchy
fi
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#

# aliases
# Codex's shared daemon inherits one TMUX_PANE, causing tmux-agent-sidebar
# states from different panes to overwrite each other. Keep each launch local.
alias codex='codex --no-daemon'
alias k='kubectl'
alias lz='lazygit'
alias t="$HOME/.config/tmux/project"

dpass() {
  dcli password -o console "$@" | wl-copy --trim-newline
}
