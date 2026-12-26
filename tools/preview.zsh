#!/bin/zsh -f
# Prints sample prompts for the given theme files, or for this repo's theme.
# Segments are "text|fg|bg".
export LC_ALL=en_US.UTF-8
L=$'\ue0b0' R=$'\ue0b2'
left() {
  local s p= out= ; local -a a
  for s; do a=("${(@s:|:)s}")
    [[ -n $p ]] && { [[ $p == $a[3] ]] && out+="%F{$a[2]}"$'\ue0b1' || out+="%K{$a[3]}%F{$p}$L" }
    out+="%K{$a[3]}%F{$a[2]} $a[1] "; p=$a[3]
  done
  print -P -- "$out%k%F{$p}$L%f"
}
right() {
  local s p= out= ; local -a a
  for s; do a=("${(@s:|:)s}")
    [[ $p == $a[3] ]] && out+="%F{$a[2]}"$'\ue0b3' || out+="%F{$a[3]}$R"
    out+="%K{$a[3]}%F{$a[2]} $a[1] "; p=$a[3]
  done
  print -P -- "$out%k%f"
}
show() { print -n -- "  ${(r:11:)1}"; shift; "$@" }
g() { local f=POWERLEVEL9K_$2_FOREGROUND b=POWERLEVEL9K_$2_BACKGROUND; REPLY="$1|${(P)f}|${(P)b}"; }
row() { local n=$1 s=$2; shift 2; local -a o; local t k; for t k; do g $t $k; o+=("$REPLY"); done; show $n $s "${o[@]}"; }
(( $# )) || set -- ${0:A:h:h}/powerlevel9k-*.zsh
for f; do
  source $f; _config_powerline; print "\n${${f:t:r}#powerlevel9k-}"
  row clean     left user@mac CONTEXT_DEFAULT '~/project' DIR_DEFAULT venv VIRTUALENV main VCS_CLEAN
  row modified  left user@mac CONTEXT_DEFAULT '~/project' DIR_DEFAULT 'main !' VCS_MODIFIED
  row untracked left user@mac CONTEXT_DEFAULT '~/project' DIR_DEFAULT 'main ?' VCS_UNTRACKED
  row conflict  left user@mac CONTEXT_DEFAULT '~/project' DIR_DEFAULT 'main ~' VCS_CONFLICTED
  row remote    left user@server CONTEXT_REMOTE '~/project' DIR_DEFAULT
  row sudo      left user@mac CONTEXT_SUDO '~/project' DIR_DEFAULT
  row root      left root@mac CONTEXT_ROOT /etc DIR_ETC locked DIR_WRITABLE_FORBIDDEN
  row right     right '✓' STATUS_OK 12s COMMAND_EXECUTION_TIME jobs BACKGROUND_JOBS 'go 1.25' GOENV aws AWS 1042 HISTORY
  row error     right '✘ 1' STATUS_ERROR 1042 HISTORY
done
print
