typeset -a items=(3 -1 4 -2 5)
integer total=0

for item in "${items[@]}"; do
  (( item < 0 )) && continue
  (( total += item ))
done

print -r -- "$total"
