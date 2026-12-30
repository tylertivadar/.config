zstyle ':omz:alpha:lib:git' async-prompt no

# Antidote
export ANTIDOTE_HOME="$XDG_DATA_HOME/antidote"
zstyle ':antidote:bundle' file "$ZDOTDIR/plugins.txt"
zstyle ':antidote:static' file "$XDG_CACHE_HOME/antidote/plugins.zsh"
if [[ -r /opt/homebrew/opt/antidote/share/antidote/antidote.zsh ]]; then
  source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh
else
  source "$XDG_DATA_HOME/antidote-manager/antidote.zsh"
fi
antidote load
