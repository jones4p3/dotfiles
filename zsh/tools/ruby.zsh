# Ruby aus Homebrew samt den Programmen installierter Gems.
# Ohne Homebrew-Ruby passiert nichts (dann gilt das Ruby des Systems).
brew_prefix=${HOMEBREW_PREFIX:-/opt/homebrew}
if [[ -d $brew_prefix/opt/ruby/bin ]]; then
  path=($brew_prefix/opt/ruby/bin $path)
  # Gem-Ordner der hoechsten installierten Ruby-Version, ohne feste Nummer
  gems=($brew_prefix/lib/ruby/gems/*/bin(Nn))
  (( $#gems )) && path=($gems[-1] $path)
  unset gems
fi
unset brew_prefix
return 0
