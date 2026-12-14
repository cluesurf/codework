var firstEven = Fn.new { |nums|
  for (n in nums) {
    if (n % 2 == 0) return n
  }
  return -1
}

System.print(firstEven.call([3, 7, 8, 10]))
System.print(firstEven.call([1, 3, 5]))
