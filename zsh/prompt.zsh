# Prompt fuer die zsh. Wird aus zsh/zshrc geladen.
#
# Links:   [user@host] Pfad (Git-Status) ❯
# Rechts:  [Python-Umgebung] Uhrzeit
# Teile in [] erscheinen nur bei Bedarf: user@host per SSH, die Python-Umgebung
# nur, wenn eine aktiv ist. Der Git-Teil fehlt ausserhalb von Repos.
# Beispiel:  ~/Coding/cra (main?1) ❯                    Py cra  14:10:46
setopt PROMPT_SUBST
autoload -Uz add-zsh-hook

# Farben (0-255). Palette anzeigen mit:
#   for i in {0..255}; do print -Pn "%F{$i}${(l:4:)i}%f"; (( i % 16 == 15 )) && print; done
prompt_c_dir=39          # Pfad
prompt_c_paren=244       # Klammern um den Git-Teil
prompt_c_branch=76       # Branch-Name
prompt_c_changed=178     # geaenderte Dateien
prompt_c_untracked=39    # neue Dateien
prompt_c_venv_bg=238     # Hintergrund der Python-Umgebung
prompt_c_venv_fg=252     # Schrift der Python-Umgebung
prompt_c_time=66         # Uhrzeit

# Git-Teil: (branch⇣1⇡2+3!4?5)
#   ⇣ hinter dem Remote   ⇡ voraus   + vorgemerkt (staged)   ! geaendert   ? neu (untracked)
prompt_git_update() {
  prompt_git=''
  local out
  out=$(command git status --porcelain=v2 --branch 2>/dev/null) || return 0

  local line branch='' oid='' ahead=0 behind=0 staged=0 changed=0 untracked=0
  local -a ab
  for line in ${(f)out}; do
    case $line in
      '# branch.oid '*)  oid=${line#\# branch.oid } ;;
      '# branch.head '*) branch=${line#\# branch.head } ;;
      '# branch.ab '*)
        ab=(${=line})
        ahead=${ab[3]#+}
        behind=${ab[4]#-}
        ;;
      '1 '*|'2 '*)
        [[ ${line[3]} != . ]] && (( staged += 1 ))
        [[ ${line[4]} != . ]] && (( changed += 1 ))
        ;;
      'u '*) (( changed += 1 )) ;;
      '? '*) (( untracked += 1 )) ;;
    esac
  done

  [[ $branch == '(detached)' ]] && branch="@${oid[1,7]}"
  branch=${branch//\%/%%}

  local s="%F{$prompt_c_branch}${branch}%f"
  (( behind ))    && s+="%F{$prompt_c_branch}⇣${behind}%f"
  (( ahead ))     && s+="%F{$prompt_c_branch}⇡${ahead}%f"
  (( staged ))    && s+="%F{$prompt_c_changed}+${staged}%f"
  (( changed ))   && s+="%F{$prompt_c_changed}!${changed}%f"
  (( untracked )) && s+="%F{$prompt_c_untracked}?${untracked}%f"
  prompt_git=" %F{$prompt_c_paren}(%f${s}%F{$prompt_c_paren})%f"
  return 0
}

# Python-Umgebung rechts, mit grauem Hintergrund: " Py cra "
# Heisst der Ordner der Umgebung nur .venv/venv/env, wird der Projektordner angezeigt.
export VIRTUAL_ENV_DISABLE_PROMPT=1   # activate soll den Prompt nicht selbst aendern
prompt_venv_update() {
  prompt_venv=''
  [[ -n $VIRTUAL_ENV ]] || return 0
  local name=${VIRTUAL_ENV:t}
  [[ $name == (.venv|venv|.env|env) ]] && name=${VIRTUAL_ENV:h:t}
  name=${name//\%/%%}
  prompt_venv="%K{$prompt_c_venv_bg}%F{$prompt_c_venv_fg} Py ${name} %f%k "
  return 0
}

add-zsh-hook precmd prompt_git_update
add-zsh-hook precmd prompt_venv_update

prompt_host=''
[[ -n $SSH_CONNECTION ]] && prompt_host='%F{magenta}%n@%m%f '

# Das Zeichen am Ende ist gruen, nach einem fehlgeschlagenen Befehl rot (als root: #).
PROMPT='${prompt_host}%F{$prompt_c_dir}%~%f${prompt_git} %(?.%F{green}.%F{red})%(!.#.❯)%f '
RPROMPT='${prompt_venv}%F{$prompt_c_time}%*%f'
