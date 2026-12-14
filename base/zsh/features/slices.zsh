typeset -a elements=(10 20 30 40 50)
integer total=0

for value in "${elements[@]:1:3}"; do
  (( total += value ))
done

print -r -- "$total"
