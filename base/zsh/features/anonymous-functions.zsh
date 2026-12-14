makeAdder() {
  local targetName=$1
  local -i step=$2
  eval "${targetName}() { () { print -r -- \$(( \$1 + \$2 )); } ${step} \"\$1\"; }"
}

makeAdder addFive 5
addFive 7
