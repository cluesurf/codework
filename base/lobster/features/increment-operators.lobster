// Postfix counter++ returns the old value; prefix ++counter returns the new value
var counter = 5
let before = counter++
let after = ++counter

assert before == 5 and after == 7 and counter == 7
print([before, after, counter])
