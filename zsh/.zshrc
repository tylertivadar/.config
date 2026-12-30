# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source "$ZDOTDIR/conf.d/options.zsh"
source "$ZDOTDIR/conf.d/history.zsh"
source "$ZDOTDIR/conf.d/completion.zsh"
source "$ZDOTDIR/conf.d/aliases.zsh"
source "$ZDOTDIR/conf.d/functions.zsh"
source "$ZDOTDIR/conf.d/plugins.zsh"
source "$ZDOTDIR/conf.d/keybindings.zsh"

# Powerlevel10k
[[ -r "$ZDOTDIR/.p10k.zsh" ]] && source "$ZDOTDIR/.p10k.zsh"

# Use native VCS support without downloading gitstatusd.
typeset -g POWERLEVEL9K_DISABLE_GITSTATUS=true
