is_weekend() {
  case "$1" in
    (Sat|Sun) print -r -- "true" ;;
    (*) print -r -- "false" ;;
  esac
}

is_weekend "Sat"
is_weekend "Wed"
