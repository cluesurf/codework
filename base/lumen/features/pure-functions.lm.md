@deterministic
cell squareSum(a: Int, b: Int) -> Int / {}
  return a * a + b * b
end

cell main() -> Int
  return squareSum(3, 4)
end
