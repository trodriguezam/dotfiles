# HISTORY
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_REDUCE_BLANKS SHARE_HISTORY

# EDITING
# default WORDCHARS: *?_-.[]~=/&;!#$%^(){}<>
WORDCHARS="*?[]~=&;!#$%^(){}<>"

autoload -U history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey -e  # explicit: with EDITOR=nvim, zsh would start in vi mode
bindkey '^P' history-beginning-search-backward-end
bindkey '^N' history-beginning-search-forward-end

zmodload zsh/complist
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'l' vi-forward-char

# COLORS
# ANSI indexes, so they follow the terminal palette. Only directories in bold.
# Same colors twice: LS_COLORS (completion, tree) and LSCOLORS (macOS ls).
export LS_COLORS='di=1;34:ln=36:so=35:pi=33:bd=1;33:cd=1;33:or=31:mi=31:ex=33'
export LSCOLORS='ExgxfxdxdxDxDxdxdxExEx'

# COMPLETION
fpath=($XDG_DATA_HOME/zsh/site-functions /opt/homebrew/share/zsh/site-functions $fpath)
autoload -U compinit && compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"
compdef -d aws

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' complete-options true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"

# PROMPT
# Full path up to 4 levels; deeper, the first and the last two.
# Plant icon (U+E22F): green or red by exit status.
PROMPT=$'\n%B%(5~|%-1~/.../%2~|%~)%b %B%F{%(?.green.red)}%f%b '

# LS
# Directories first: zsh globs directories, then files, and `ls -f` keeps that order. Plain ls for several paths, a single file, or an explicit sort (-t -S -r).
ls_grouped() {
  local -a opts; while [[ $1 == -* ]]; do opts+=$1; shift; done
  if (( $# > 1 )) || [[ -n $1 && ! -d $1 ]] || [[ "$opts" == *[tSr]* ]]; then
    command ls -GF $opts "$@"; return
  fi
  local q=N; [[ "$opts" == *[aA]* ]] && q=ND
  ( cd -q -- ${1:-.} || return
    local -a items=( *($q/) *($q^/) )
    (( $#items )) && command ls -dfGF $opts -- $items )
}
compdef ls_grouped=ls

# ALIASES
alias ls='ls_grouped'
alias ll='ls_grouped -loh'
alias la='ls_grouped -loha'
alias lt='tree -L 2 --dirsfirst -F'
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
