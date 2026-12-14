integer counter=5
integer before=$(( counter++ ))
integer after=$(( ++counter ))

print -r -- "before=$before after=$after counter=$counter"
