typeset -a log=()

record_sign() {
  local -i number=$1
  if (( number > 0 )); then
    log+=("pos")
  elif (( number == 0 )); then
    log+=("zero")
  else
    log+=("neg")
  fi
}

record_sign 7
record_sign 0
record_sign -4
print -r -- "${log[*]}"
