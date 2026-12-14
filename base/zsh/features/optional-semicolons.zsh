sumPair() {
  local -i left=$(( $1 + 1 ))
  local -i right=$(( $2 + 1 ))
  print -r -- $(( left + right ))
}

sumPair 4 5
