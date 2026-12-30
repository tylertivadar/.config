alias reload='exec zsh -l'

alias ll='ls -lah'
alias l='ls -h'

alias ..='cd ..'
alias ...='cd ../..'

[[ ! -r "$ZDOTDIR/aliases.local.zsh" ]] || source "$ZDOTDIR/aliases.local.zsh"
