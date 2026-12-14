function halvings(n : int) : int {
  var remaining = n
  var steps = 0
  while (remaining > 1) {
    remaining = remaining / 2
    steps += 1
  }
  return steps
}

print(halvings(16))
print(halvings(1))
