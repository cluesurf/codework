integer maskA=2#1100
integer maskB=2#1010

print -r -- "and=$(( maskA & maskB ))"
print -r -- "or=$(( maskA | maskB ))"
print -r -- "xor=$(( maskA ^ maskB ))"
print -r -- "not4=$(( ~maskA & 2#1111 ))"
