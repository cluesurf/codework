int less = 3 <=> 7
int equal = 5 <=> 5
int greater = 9 <=> 2

assert less == -1
assert equal == 0
assert greater == 1
println([less, equal, greater])
