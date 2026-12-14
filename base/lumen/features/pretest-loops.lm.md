cell halvings(start: Int) -> Int
  let mut n = start
  let mut steps = 0
  while n > 1
    n = n / 2
    steps = steps + 1
  end
  return steps
end
