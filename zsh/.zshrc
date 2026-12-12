# OPTIONS
setopt INTERACTIVE_COMMENTS

# HISTORY
HISTFILE="$HOME/.local/state/zsh/history"
HISTSIZE=50000
SAVEHIST=50000
setopt INC_APPEND_HISTORY EXTENDED_HISTORY
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE

# EDITING
# Remove from defaults: -./
WORDCHARS='*?[]~=&;!#$%^(){}<>_'
KEYTIMEOUT=1

# Escape sequences
ESC='^['
BS='^?'
ALT='^['
ALT_LEFT='^[b'
ALT_RIGHT='^[f'
CMD_BS='^U'
CMD_LEFT='^A'
CMD_RIGHT='^E'
DEL='^[[3~'

bindkey -v
bindkey -M viins "$DEL" delete-char
bindkey -M viins "$BS" backward-delete-char
bindkey -M viins "$ALT$BS" backward-kill-word
bindkey -M viins "$ALT_LEFT" backward-word
bindkey -M viins "$ALT_RIGHT" forward-word
bindkey -M viins "$CMD_BS" backward-kill-line
bindkey -M viins "$CMD_LEFT" beginning-of-line
bindkey -M viins "$CMD_RIGHT" end-of-line

autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey -M viins '^P' history-beginning-search-backward-end
bindkey -M viins '^N' history-beginning-search-forward-end

# COLORS
# ANSI indexes, so they follow the terminal palette. Only directories in bold.
# Same colors twice: LS_COLORS (completion, tree) and LSCOLORS (macOS ls).
export LS_COLORS='di=1;34:ln=36:so=35:pi=33:bd=1;33:cd=1;33:or=31:mi=31:ex=33'
export LSCOLORS='ExgxfxdxdxDxDxdxdxExEx'

# Cursor as in Neovim (nvim/lua/core/cursor.lua): a block colored by mode,
# 34 in normal, 2 in insert, 3 in visual (highlight is 58), and an underline
# in 1 in replace. Asked to Rex (OSC 4) on each prompt, so the colors follow
# its theme.
zle_highlight=(region:bg=58)
typeset -A cursor_rgb
cursor_query() {
  local i c reply
  for i in 1 2 3 34; do
    reply=
    print -n "\e]4;$i;?\e\\" > $TTY
    while read -rsk1 -t0.1 c && [[ $c != ($'\a'|\\) ]]; do reply+=$c; done
    cursor_rgb[$i]=${${reply##*;}%$'\e'}
  done
}

# Visual and replace aren't keymaps: v/V leave $KEYMAP at vicmd and set
# REGION_ACTIVE to 1 or 2; R leaves it at main with "overwrite" in $ZLE_STATE.
# Only zle-line-pre-redraw sees them. (r and d/c/y run no hook at all.)
cursor_mode() {
  local c=2 s=2  # palette index; DECSCUSR shape: 2 block, 4 underline
  if (( REGION_ACTIVE )); then c=3
  elif [[ $KEYMAP == vicmd ]]; then c=34
  elif [[ $ZLE_STATE == *overwrite* ]]; then c=1 s=4
  fi
  [[ $c.$s == $cursor_cur ]] || { printf '\e]12;%s\e\\\e[%s q' "$cursor_rgb[$c]" $s > $TTY; cursor_cur=$c.$s }
}
zle-line-init() { cursor_query; cursor_cur=; cursor_mode }
zle-keymap-select() { cursor_mode }
zle-line-pre-redraw() { cursor_mode }
zle-line-finish() { print -n '\e]112\e\\\e[0 q' > $TTY }
zle -N zle-line-init; zle -N zle-keymap-select; zle -N zle-line-pre-redraw; zle -N zle-line-finish

# COMPLETION
# Own functions, then generated completions, then Homebrew's.
fpath=($ZDOTDIR/functions $HOME/.local/share/zsh/site-functions /opt/homebrew/share/zsh/site-functions $fpath)
autoload -Uz compinit && compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' complete-options true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"

# hjkl in the completion menu.
zmodload zsh/complist
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'l' vi-forward-char

# PROMPT
source $ZDOTDIR/prompt.zsh

# FUNCTIONS AND ALIASES
alias ls='eza'
alias la='eza --classify=auto --long --icons=auto --all --sort=Name --group-directories-first --modified --total-size'
alias lt='eza --classify=auto --long --icons=auto --all --sort=Name --group-directories-first --modified --total-size --tree --level 2'
alias rm='rm -i'

# TERMINAL INTEGRATION
if [[ $TERM_PROGRAM == rex ]]; then
  # OSC 133 marks prompt and command; OSC 7 reports the directory.
  _rex_precmd()  { print -n "\e]133;D;$?\a\e]7;file://$HOST${PWD// /%20}\a" }
  _rex_preexec() { print -n "\e]133;C\a" }
  precmd_functions+=(_rex_precmd)
  preexec_functions+=(_rex_preexec)
  PROMPT=$'%{\e]133;A\e\\%}'"$PROMPT"$'%{\e]133;B\e\\%}'
fi
