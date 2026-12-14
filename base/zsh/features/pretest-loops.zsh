halvings() {
  local -i number=$1
  local -i steps=0
  while (( number > 1 )); do
    (( number /= 2, steps++ ))
  done
  print -r -- "$steps"
}

halvings 1
halvings 16
