let probeCount = 0

let safeDivides = fun(divisor: Int, dividend: Int) -> Bool do
  return(divisor != 0 and (dividend % divisor == 0))
end

let probeSideEffect = fun() -> Bool do
  probeCount = probeCount + 1
  return(true)
end

let first = safeDivides(0, 10)
let second = true or probeSideEffect()
print([first, second, probeCount])
