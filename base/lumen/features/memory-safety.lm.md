cell sumSlice(values: list[Int]) -> Int
  let mut total = 0
  for v in values
    total = total + v
  end
  return total
end

cell main() -> (Int, Int)
  let mut values = [4, 6, 10]
  let before = sumSlice(values)
  values = append(values, 5)
  return (before, sumSlice(values))
end
