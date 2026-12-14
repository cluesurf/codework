function countDigits(n : int) : int {
  var remaining = n < 0 ? -n : n
  var digits = 0
  do {
    digits += 1
    remaining = remaining / 10
  } while (remaining > 0)
  return digits
}

print(countDigits(0))
print(countDigits(4096))
