cell makeAdder(step: Int) -> fn(Int) -> Int
  return fn(x: Int) -> Int => x + step
end

cell main() -> Int
  let addFive = makeAdder(5)
  return addFive(7)
end
