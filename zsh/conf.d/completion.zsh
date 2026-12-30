# Completion and the Oh My Zsh Git plugin's version cache.
ZSH_CACHE_DIR="$XDG_CACHE_HOME/zsh"
mkdir -p -m 700 "$ZSH_CACHE_DIR"
autoload -Uz compinit
compinit -d "$ZSH_CACHE_DIR/zcompdump"
