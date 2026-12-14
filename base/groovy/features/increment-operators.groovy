int counter = 5
int before = counter++
int after = ++counter

assert before == 5
assert after == 7
assert counter == 7
println([before, after, counter])
