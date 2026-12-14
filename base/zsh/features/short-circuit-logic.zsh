integer probeCount=0

probeSideEffect() {
  (( probeCount++ ))
  return 0
}

safeDivides() {
  local -i divisor=$1 dividend=$2
  (( divisor != 0 && dividend % divisor == 0 ))
}

safeDivides 0 10 && print -r -- "divides" || print -r -- "safe"
true || probeSideEffect
print -r -- "probeCount=$probeCount"
