# Prompt: directory, git and a plant (U+E22F), green or red by exit status.
#
#   ~/Phaway/aldera main+*? ⇡2 ⇣1 ≡1 rebase
#
# Directory: full up to 4 levels; deeper, the first and the last two.
# Git, after the branch (or the short hash when detached):
#   + staged   * unstaged   ? untracked   ⇡ ahead   ⇣ behind   ≡ stashes
#   and, in yellow, an operation in progress (rebase, merge, cherry-pick...).
#
# Git runs in the background (zle -F), so the prompt never waits for it: the
# segment shows up, or updates, once `git status` finishes. In another repo,
# it stays blank until then rather than showing the previous one.

setopt PROMPT_SUBST  # values are expanded on each prompt; % in them is escaped
autoload -Uz add-zsh-hook

typeset -g _prompt_color _prompt_git _prompt_git_fd

PROMPT=$'\n%B%(5~|%-1~/.../%2~|%~)%b${_prompt_git:+ $_prompt_git} %B%F{$_prompt_color}%f%b '

# Prints the git segment for $PWD, or nothing outside a repo.
_prompt_git_info() {
  local gitdir
  gitdir=$(git rev-parse --git-dir 2>/dev/null) || return

  local line branch oid ahead behind stash staged unstaged untracked
  for line in ${(f)"$(git status --porcelain=v2 --branch --show-stash 2>/dev/null)"}; do
    case $line in
      ('# branch.oid '*)  oid=${line[14,20]} ;;
      ('# branch.head '*) branch=${line[15,-1]} ;;
      ('# branch.ab '*)   ahead=${${(z)line}[3]#+} behind=${${(z)line}[4]#-} ;;
      ('# stash '*)       stash=${line[9,-1]} ;;
      ([12]' '*)          [[ ${line[3]} != . ]] && staged=+
                          [[ ${line[4]} != . ]] && unstaged='*' ;;
      ('u '*)             unstaged='*' ;;
      ('? '*)             untracked='?' ;;
    esac
  done
  [[ $branch == '(detached)' ]] && branch=$oid

  # The first file found names the operation in progress.
  local file op
  for file op in rebase-merge rebase  rebase-apply rebase  MERGE_HEAD merge \
                 CHERRY_PICK_HEAD cherry-pick  REVERT_HEAD revert  BISECT_LOG bisect; do
    [[ -e $gitdir/$file ]] && break
    op=
  done

  local out="%F{8}${branch//\%/%%}$staged$unstaged$untracked"
  (( ahead ))  && out+=" ⇡$ahead"
  (( behind )) && out+=" ⇣$behind"
  (( stash ))  && out+=" ≡$stash"
  out+='%f'
  [[ -n $op ]] && out+=" %F{yellow}$op%f"
  print -r -- $out
}

_prompt_precmd() {
  (( $? )) && _prompt_color=red || _prompt_color=green

  # Drop a query still running from the previous prompt.
  if [[ -n $_prompt_git_fd ]]; then
    zle -F $_prompt_git_fd
    exec {_prompt_git_fd}<&-
  fi
  exec {_prompt_git_fd}< <(_prompt_git_info)
  zle -F -w $_prompt_git_fd _prompt_git_done
}

# Called by zle when the query finishes: store the result and redraw.
_prompt_git_done() {
  local info
  read -r -u $_prompt_git_fd info
  zle -F $_prompt_git_fd
  exec {_prompt_git_fd}<&-
  _prompt_git_fd=
  if [[ $info != $_prompt_git ]]; then
    _prompt_git=$info
    zle reset-prompt
  fi
}
zle -N _prompt_git_done

_prompt_chpwd() { _prompt_git= }

add-zsh-hook precmd _prompt_precmd
add-zsh-hook chpwd _prompt_chpwd
