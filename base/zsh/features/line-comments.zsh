# Doubles the provided integer value.
doubleValue() {
  local -i number=$1
  print -r -- $(( number * 2 )) # multiply by 2 and output result
}

doubleValue 21
