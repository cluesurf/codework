first_even() {
  local -i number
  for number in "$@"; do
    if (( number % 2 == 0 )); then
      print -r -- "$number"
      return 0
    fi
  done
  print -r -- -1
}

first_even 3 7 8 10
first_even 1 3 5
