
# Machine-local environment (secrets, tool config). Not tracked by dotfiles.
[[ -f "$HOME/.zshenv.local" ]] && source "$HOME/.zshenv.local"

# Rex renders images via libghostty but doesn't identify as Ghostty, so tell Claude Code to use terminal
# images anyway. Lives here, not in .zshrc, because Rex tabs that run claude directly start a login,
# non-interactive zsh, which skips .zshrc.
[[ $TERM_PROGRAM == rex ]] && export CLAUDE_CODE_FORCE_TERMINAL_IMAGES=1
