# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

function cheat {
    curl "https://cheat.sh/$1"
}
function repeat {
  python3 -c "print('$1'*$2)"
}

function free {
  $1 >/dev/null 2&>1 & disown
}

export PATH="$PATH:/usr/sbin:/home/linuxbrew/.linuxbrew/bin"
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git tmux)
source $ZSH/oh-my-zsh.sh
export EDITOR='nvim'
export VISUAL='nvim'

alias rcat="cat"
alias cat="batcat --no-paging"
alias cs="xclip -selection clipboard"
alias wclip="iconv -f UTF-8 -t UTF-16LE | clip.exe"
alias start="xdg-open &>/dev/null & disown"

if [[ -z "$TMUX" ]]; then
  tmux attach || tmux new-session
fi

# Used for nvim 10.x
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH="$PATH:/home/y4nz/dev/utils"
export PATH="$PATH:/home/yanz/.local/bin"

export dev="/mnt/c/Users/yoni/dev/"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
