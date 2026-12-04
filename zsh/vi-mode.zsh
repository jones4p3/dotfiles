# vi-Tasten fuer die zsh-Kommandozeile. Wird aus zsh/zshrc geladen.

bindkey -v                    # vi-Tasten in der Kommandozeile
KEYTIMEOUT=1                  # Esc reagiert sofort statt nach 0,4 s

# Backspace loescht auch Text, der vor dem letzten Wechsel in den Einfuege-Modus stand
bindkey '^?' backward-delete-char
# Ctrl+R sucht weiterhin in der History
bindkey '^R' history-incremental-search-backward

# v im Normal-Modus oeffnet die aktuelle Zeile in vim
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd 'v' edit-command-line

# Cursor zeigt den Modus: Balken beim Einfuegen, Block im Normal-Modus
zle-keymap-select() {
  if [[ $KEYMAP == vicmd ]]; then print -n '\e[2 q'; else print -n '\e[6 q'; fi
}
zle -N zle-keymap-select
zle-line-init() { print -n '\e[6 q' }      # jede neue Zeile startet im Einfuege-Modus
zle -N zle-line-init

# Vor dem Start eines Programms (z. B. vim) wieder auf Block stellen
autoload -Uz add-zsh-hook
prompt_cursor_reset() { print -n '\e[2 q' }
add-zsh-hook preexec prompt_cursor_reset
