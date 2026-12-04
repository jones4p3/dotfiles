# bun. Ohne ~/.bun passiert nichts.
[[ -d $HOME/.bun ]] || return 0
export BUN_INSTALL="$HOME/.bun"
path=($BUN_INSTALL/bin $path)
[[ -s $BUN_INSTALL/_bun ]] && source "$BUN_INSTALL/_bun"   # Completion
return 0
