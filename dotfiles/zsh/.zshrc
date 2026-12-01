export PATH="$PATH:$HOME/.cabal/bin:$HOME/.ghcup/bin"

bindkey -v
export KEYTIMEOUT=1

setopt PROMPT_SUBST

function zle-keymap-select {
    if [[ $KEYMAP == vicmd ]]; then
        VI_MODE="%F{green}[N]%f"
    else
        VI_MODE="%F{blue}[I]%f"
    fi
    zle reset-prompt
}

function zle-line-init {
    VI_MODE="%F{blue}[I]%f"
    zle reset-prompt
}

zle -N zle-keymap-select
zle -N zle-line-init

PROMPT='${VI_MODE} %n@%m %~ %# '

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

eval "$(zoxide init zsh)"
