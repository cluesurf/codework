expression="6 * 7"
eval "integer result=\$(( ${expression} ))"
print -r -- "$result"
