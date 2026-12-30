# Create a directory and enter it.
mkcd() {
  if (( $# != 1 )) || [[ -z $1 ]]; then
    print -u2 'Usage: mkcd <directory>'
    return 2
  fi
  mkdir -p -- "$1" && builtin cd -- "${1:a}"
}
