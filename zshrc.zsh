export ZSH="$HOME/.oh-my-zsh"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"
setopt correct no_beep auto_cd interactive_comments
path=("$HOME/.local/bin" "/opt/homebrew/opt/binutils/bin" $path)
export PATH
if command -v brew >/dev/null 2>&1; then
  p="$(brew --prefix)"
  [[ -f "$p/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && source "$p/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  [[ -f "$p/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && source "$p/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi
alias vi=nvim log='clear && exec zsh' zen='open -a "Zen"' fnr='open -a Finder' sf='open -a Safari' mail='open -a Mail' wt='open -a WhatsApp' pass='open -a Passwords' conf='open -a "System Settings"'
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
[[ -f "$HOME/.env" ]] && set -a && source "$HOME/.env" && set +a
