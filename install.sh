#!/bin/sh
# Verlinkt die Dateien aus ~/.dotfiles ins Home-Verzeichnis.
# Kann beliebig oft ausgefuehrt werden.
set -e

DOT="$HOME/.dotfiles"
STAMP="$(date +%Y%m%d-%H%M%S)"

link() {
  src="$DOT/$1"
  dst="$HOME/$2"
  # Eine vorhandene echte Datei wird gesichert, nicht ueberschrieben.
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.backup-$STAMP"
    echo "gesichert: $dst -> $dst.backup-$STAMP"
  fi
  ln -sfn "$src" "$dst"
  echo "verlinkt:  $dst -> $src"
}

link zsh/zshrc    .zshrc
link zsh/zprofile .zprofile
link vim/vimrc    .vimrc
link bash/bashrc  .bashrc

# zsh-Plugins holen, falls sie fehlen (optional, braucht git und Netz)
PLUGINS="$HOME/.zsh/plugins"
mkdir -p "$PLUGINS"
for name in zsh-autosuggestions zsh-syntax-highlighting; do
  if [ ! -d "$PLUGINS/$name" ]; then
    git clone --depth=1 "https://github.com/zsh-users/$name.git" "$PLUGINS/$name" ||
      echo "Hinweis: $name konnte nicht geladen werden, die Shell laeuft auch ohne."
  fi
done

echo "Fertig. Neue Shell starten: exec zsh"
