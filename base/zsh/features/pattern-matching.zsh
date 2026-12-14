setopt extended_glob

classifyScore() {
  case "$1" in
    (100) print -r -- "perfect" ;;
    (<80-99>) print -r -- "strong" ;;
    (<60-79>) print -r -- "passing" ;;
    (*) print -r -- "retry" ;;
  esac
}

for score in 100 88 65 42; do
  classifyScore "$score"
done
