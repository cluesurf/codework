pickLabel() {
  local flag=$1
  if [[ $flag == true ]]; then
    local label="enabled"
  else
    local label="disabled"
  fi
  print -r -- "$label"
}

pickLabel true
pickLabel false
