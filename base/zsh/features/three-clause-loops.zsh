integer total=0
for (( x = 1; x < 100; x *= 2 )); do
  (( total += x ))
done

print -r -- "$total"
