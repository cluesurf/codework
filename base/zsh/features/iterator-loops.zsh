typeset -a words=(ant bear cat)
integer total=0

for word in "${words[@]}"; do
  (( total += ${#word} ))
done

print -r -- "$total"
