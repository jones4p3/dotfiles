# Node ueber nvm. Ohne installiertes nvm passiert nichts.
[[ -s $HOME/.nvm/nvm.sh ]] || return 0
export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"
[[ -s $NVM_DIR/bash_completion ]] && source "$NVM_DIR/bash_completion"
return 0
