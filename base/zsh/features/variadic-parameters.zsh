sumAll() {
  local -i total=0
  local -i value
  for value in "$@"; do
    (( total += value ))
  done
  print -r -- "$total"
}

sumAll 1 2 3 4
