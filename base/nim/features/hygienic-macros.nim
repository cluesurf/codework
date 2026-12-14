template swap(a, b: var int) =
  let temp = a
  a = b
  b = temp

var temp = 10
var other = 25
swap(temp, other)
echo temp, " ", other
