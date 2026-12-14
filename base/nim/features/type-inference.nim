import std/sequtils

let numbers = @[1, 2, 3]
let doubled = numbers.mapIt(it * 2)
var total = 0
for value in doubled:
  total += value

echo total
