cell sumPair(a: Int, b: Int) -> Int
  let left = a + 1
  let right = b + 1
  return left + right
end

cell main() -> Int
  return sumPair(4, 5)
end
