# Aliase fuer zsh und bash. Nur Syntax verwenden, die beide verstehen.

alias cl='clear'
alias cc='claude'

# ls mit Farben: macOS und Linux brauchen unterschiedliche Schalter
case "$(uname -s)" in
  Darwin) alias ls='ls -G' ;;
  *)      alias ls='ls --color=auto' ;;
esac
alias ll='ls -lh'
alias la='ls -lAh'
alias l='ls -lah'

# Clipboard: macOS pbcopy, Linux wl-copy oder xclip
clip() {
  if command -v pbcopy >/dev/null 2>&1; then pbcopy
  elif command -v wl-copy >/dev/null 2>&1; then wl-copy
  elif command -v xclip >/dev/null 2>&1; then xclip -selection clipboard
  else echo "Kein Clipboard-Programm gefunden" >&2; return 1
  fi
}

# Aktuellen Pfad kopieren
pc() { printf %s "$PWD" | clip && echo "Copied $PWD"; }

# Inhalt einer Datei kopieren: cpf notizen.txt
cpf() {
  [ -f "$1" ] || { echo "Keine Datei: $1" >&2; return 1; }
  clip < "$1" && echo "Copied contents of $1"
}
