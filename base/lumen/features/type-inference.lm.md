cell main() -> Int
  let numbers = [1, 2, 3]
  let mut total = 0
  for n in numbers
    let doubled = n * 2
    total = total + doubled
  end
  return total
end
