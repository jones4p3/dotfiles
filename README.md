# dotfiles

Shell- und Editor-Konfiguration fuer macOS und Linux.

## Neue Maschine

    git clone https://github.com/jones4p3/dotfiles.git ~/.dotfiles
    ~/.dotfiles/install.sh
    exec zsh

Voraussetzungen: `zsh` und `git`. Fuer die Plugins braucht `install.sh` Netzzugang;
ohne Netz laeuft die Shell trotzdem.

## Aufbau

- `zsh/zshrc`: interaktive zsh (History, Completion, Werkzeuge, Plugins)
- `zsh/prompt.zsh`: Prompt (Pfad, Git-Status, Python-Umgebung, Uhrzeit), wird aus
  `zsh/zshrc` geladen
- `zsh/vi-mode.zsh`: vi-Tasten fuer die Kommandozeile, wird aus `zsh/zshrc` geladen
- `zsh/tools/*.zsh`: ein Baustein pro Werkzeug (Android/Java, Node, bun, Ruby),
  wird aus `zsh/zshrc` geladen
- `zsh/zprofile`: Pfade, die vom Betriebssystem abhaengen
- `bash/bashrc`: dieselben Einstellungen fuer bash, fuer Maschinen ohne zsh
- `shell/aliases.sh`: Aliase fuer zsh und bash
- `vim/vimrc`: vim
- `install.sh`: legt die Symlinks im Home-Verzeichnis an

Maschinenspezifisches und Secrets stehen in `~/.zshrc.local` (nicht im Repo).

## Was install.sh macht

- Verlinkt `zsh/zshrc` nach `~/.zshrc`, `zsh/zprofile` nach `~/.zprofile`,
  `vim/vimrc` nach `~/.vimrc` und `bash/bashrc` nach `~/.bashrc`.
- Liegt dort schon eine echte Datei, wird sie nach `<name>.backup-<Datum>-<Uhrzeit>`
  verschoben und nicht ueberschrieben.
- Klont `zsh-autosuggestions` und `zsh-syntax-highlighting` nach `~/.zsh/plugins`,
  falls sie fehlen.
- Kann beliebig oft laufen: vorhandene Symlinks werden nur neu gesetzt.

Das Skript ist als ausfuehrbar markiert (`chmod +x`), damit der Aufruf
`~/.dotfiles/install.sh` direkt funktioniert. Git speichert dieses Bit mit, es
ueberlebt also den Clone. Ohne das Bit ginge nur `sh ~/.dotfiles/install.sh`.

## Welche Datei wann geladen wird

- `~/.zprofile`: einmal pro Login-Shell, vor `~/.zshrc`. Gedacht fuer `PATH` und
  Umgebungsvariablen. macOS-Terminals starten jede Shell als Login-Shell, unter
  Linux ist es meist nur der Login selbst (auch per SSH).
- `~/.zshrc`: bei jeder interaktiven Shell. Gedacht fuer Prompt, History,
  Completion, Tastenbelegung, Aliase und Plugins.

`zsh/zprofile` darf deshalb nur Pfade setzen, die es auf der Maschine wirklich
gibt, zum Beispiel:

    [[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

Feste Pfade wie `/Users/<name>/...` gehoeren nicht ins Repo, sondern `$HOME/...`.

## Werkzeuge (zsh/tools)

Jede Datei in `zsh/tools` richtet genau ein Werkzeug ein und prueft zuerst selbst,
ob es auf der Maschine installiert ist. Fehlt es, passiert nichts. Auf einer neuen
Maschine muss deshalb nichts ausgewaehlt werden: installiert wird nur, was man
braucht, und die passende Datei greift von allein.

Neues Werkzeug: eine Datei `zsh/tools/<name>.zsh` anlegen, die mit einer Pruefung
beginnt, zum Beispiel:

    [[ -d $HOME/.bun ]] || return 0

## Aendern und synchronisieren

Die Dateien im Home-Verzeichnis sind Symlinks. Aenderungen landen also direkt in
`~/.dotfiles` und muessen nur committet werden:

    cd ~/.dotfiles
    git add -A && git commit -m "..." && git push

Auf einer anderen Maschine:

    cd ~/.dotfiles && git pull
    exec zsh

`install.sh` muss nur erneut laufen, wenn eine neue Datei verlinkt werden soll.
