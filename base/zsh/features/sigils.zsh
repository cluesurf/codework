typeset -i count=2
typeset -a scores=(10 20)
typeset -A meta=(active 1)

integer total=$(( count + ${#scores} ))
print -r -- "total=$total active=${meta[active]}"
