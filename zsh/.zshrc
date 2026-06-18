if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi



export ZSH_CONFIG="$HOME/.zsh_config"
export ZSH="$ZSH_CONFIG/modules/oh-my-zsh"
export HISTFILE="$ZSH_CONFIG/.zsh_history"
ZSH_THEME="powerlevel10k/powerlevel10k"



if [ -f "$ZSH_CONFIG/modules/plugins.zsh" ]; then
    source "$ZSH_CONFIG/modules/plugins.zsh"
fi



source $ZSH/oh-my-zsh.sh

for file in $ZSH_CONFIG/{aliases,exports,ssh}.zsh; do
    [ -r "$file" ] && source "$file"
done
unset file



[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh



export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/scripts:$PATH"
export PATH="/opt/mssql-tools18/bin:$PATH"

# Created by `pipx` on 2026-06-10 14:34:09
export PATH="$PATH:/home/luciano/.local/bin"
