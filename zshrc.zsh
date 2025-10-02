. "$HOME/.cargo/env"
typeset -g POWERLEVEL9K_INSTANT_PROMPT=off
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k" # set by `omz`
plugins=(git)
source $ZSH/oh-my-zsh.sh
# AUTOCORRECT BY ZSH 
setopt correct
setopt correct_all

# SOME CUSTOM THINGS
echo ""
echo "╭────────────────────────────────────────────╮"
echo "│             L I L C O D E R                │"
echo "│           ━━━ 11 y/o Coder ━━━             │"
echo "╰────────────────────────────────────────────╯"
echo "Code. Strike. Repeat."
echo ""

# ALIASES
alias log='clear && exec zsh'
alias swoosh="clear"
alias puff="git add * ; git commit -m 'fluff' ; git push"
autoload -Uz colors && colors
setopt prompt_subst

source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

alias ls="colorls"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
