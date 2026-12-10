export PHAWAY="$HOME/Phaway"
export EDITOR=nvim
export VISUAL=nvim
export LESS="-siNRF --use-color --no-histdups"
export MANPAGER="less -+N"
export CLAUDE_CODE_FORCE_STRIKETHROUGH=1
export HOMEBREW_NO_ENV_HINTS=1

# XDG base directories. Cache goes where macOS expects it.
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/Library/Caches"

# Keep tools out of $HOME.
export CLAUDE_CONFIG_DIR="$XDG_CONFIG_HOME/claude"
export BUN_INSTALL="$HOME/.local/share/bun"
export npm_config_cache="$XDG_CACHE_HOME/npm"
export NODE_REPL_HISTORY="$HOME/.local/state/node_repl_history"
export PSQL_HISTORY="$HOME/.local/state/psql_history"
export PYTHON_HISTORY="$HOME/.local/state/python_history"

# PATH: these go first, ahead of the system. .zprofile applies them again.
# REX_BIN_DIR, set only in Rex terminals, leads, as Rex's docs ask (The CLI > PATH).
typeset -U path  # no duplicates; on repeats, the first one wins
path_first=(${REX_BIN_DIR:+$REX_BIN_DIR} $HOME/.local/bin $BUN_INSTALL/bin /opt/homebrew/bin /opt/homebrew/sbin)
path=($path_first $path)
export PATH

# Variables GUI apps also get.
launchd_vars=(XDG_CACHE_HOME CLAUDE_CONFIG_DIR)
