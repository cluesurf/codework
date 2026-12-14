function firstEven(nums : List<Integer>) : int {
  for (n in nums) {
    if (n % 2 == 0) {
      return n
    }
  }
  return -1
}

print(firstEven({1, 3, 8, 10}))
print(firstEven({1, 3, 5}))
