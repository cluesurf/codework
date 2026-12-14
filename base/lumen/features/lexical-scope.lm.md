let base: Int = 10

cell addBase(x: Int) -> Int
  return x + base
end

cell main() -> Int
  let base: Int = 100
  return addBase(5)
end
