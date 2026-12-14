cell applyTwice(operation: fn(Int) -> Int, value: Int) -> Int
  return operation(operation(value))
end

cell main() -> Int
  return applyTwice(fn(x: Int) -> Int => x + 3, 4)
end
