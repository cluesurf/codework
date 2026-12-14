cell sumPositives() -> Int
  let items = [3, -1, 4, -2, 5]
  let mut total = 0
  for item in items
    if item < 0
      continue
    end
    total = total + item
  end
  return total
end
