var numbers = {1, 2, 3}
var doubled = numbers.map(\ n -> n * 2)
var sum = 0
for (value in doubled) {
  sum += value
}

print("${doubled} -> ${sum}")
