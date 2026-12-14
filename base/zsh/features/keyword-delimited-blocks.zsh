classifySign() {
  local -i number=$1
  if (( number > 0 )); then
    print -r -- "positive"
  elif (( number < 0 )); then
    print -r -- "negative"
  else
    print -r -- "zero"
  fi
}

classifySign 5
classifySign -3
classifySign 0
