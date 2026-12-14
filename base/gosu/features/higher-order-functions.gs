function applyTwice(fn(int) : int, value : int) : int {
  return fn(fn(value))
}

print(applyTwice(\ x -> x + 3, 4))
print(applyTwice(\ x -> x * 2, 3))
