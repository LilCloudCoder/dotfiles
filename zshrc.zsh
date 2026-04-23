if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

typeset -U path PATH
path=("$HOME/.local/bin" "/opt/homebrew/opt/binutils/bin" $path)
export PATH

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

setopt correct no_beep auto_cd interactive_comments

if command -v brew >/dev/null 2>&1; then
  BREW_PREFIX="$(brew --prefix)"
  [[ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  [[ -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"

[[ -f "$HOME/.env" ]] && set -a && source "$HOME/.env" && set +a

alias vi='nvim' log='clear && exec zsh' zen='open -a "Zen"' fnr='open -a Finder' sf='open -a Safari' mail='open -a Mail' wt='open -a WhatsApp' pass='open -a Passwords' conf='open -a "System Settings"'

[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
