# Environment for every shell, interactive or not. Sourced by ~/.zshenv.
export PHAWAY="$HOME/Phaway"

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/Library/Caches"

export EDITOR=nvim
export VISUAL=nvim
export LESS="-siRN --use-color --no-histdups"

export CLAUDE_CONFIG_DIR="$XDG_CONFIG_HOME/claude"

export BUN_INSTALL="$XDG_DATA_HOME/bun"
export npm_config_cache="$XDG_CACHE_HOME/npm"

export NODE_REPL_HISTORY="$XDG_STATE_HOME/node_repl_history"
export PSQL_HISTORY="$XDG_STATE_HOME/psql_history"
export PYTHON_HISTORY="$XDG_STATE_HOME/python_history"

typeset -U path
path=($HOME/.local/bin $BUN_INSTALL/bin $path)
export PATH

# Variables GUI apps also get
launchd_vars=(XDG_CONFIG_HOME XDG_DATA_HOME XDG_STATE_HOME XDG_CACHE_HOME CLAUDE_CONFIG_DIR)
