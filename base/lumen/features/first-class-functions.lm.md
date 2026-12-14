cell addOne(x: Int) -> Int
  return x + 1
end

cell square(x: Int) -> Int
  return x * x
end

cell main() -> Int
  let steps: list[fn(Int) -> Int] = [addOne, square]
  let mut value = 3
  for step in steps
    value = step(value)
  end
  return value
end
