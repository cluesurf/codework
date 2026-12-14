let mut probeCount = 0

cell probeSideEffect() -> Bool
  probeCount = probeCount + 1
  return true
end

cell safeDivides(divisor: Int, dividend: Int) -> Bool
  return divisor != 0 and (dividend % divisor == 0)
end

cell main() -> (Bool, Bool, Int)
  let a = safeDivides(0, 10)
  let b = true or probeSideEffect()
  return (a, b, probeCount)
end
