sum-doubled() = {
  let nums = [1, 2, 3]
  let doubled = list.map(fn(n) -> n * 2, nums)
  list.fold(fn(acc, x) -> acc + x, 0, doubled)
}

total = sum-doubled()
