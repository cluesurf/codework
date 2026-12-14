tailPair() {
  local -a items=("$@")
  print -r -- "(${items[-1]}, ${items[-2]})"
}

tailPair 10 20 30 40 50
