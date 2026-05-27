if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

typeset -U path PATH
export PATH="$PATH:$HOME/Library/Python/3.9/bin"
path=("$HOME/.local/bin" "/opt/homebrew/opt/binutils/bin" $path)
export PATH

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git)

source "$ZSH/oh-my-zsh.sh"

setopt correct no_beep auto_cd interactive_comments

# syntax highlighting only
if command -v brew >/dev/null 2>&1; then
  BREW_PREFIX="$(brew --prefix)"

  [[ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && \
    source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# zoxide
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"

# env
[[ -f "$HOME/.env" ]] && set -a && source "$HOME/.env" && set +a

# aliases
alias ls='ls -a'
alias ll='ls -lah'

alias vi='nvim'
alias log='clear && exec zsh'

alias arc='open -a "Arc"'
alias fnr='open -a Finder'
alias sf='open -a Safari'
alias mail='open -a Mail'
alias pass='open -a Passwords'
alias conf='open -a "System Settings"'

# p10k
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
