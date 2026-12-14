--!strict
local probeCount = 0

local function safeDivides(divisor: number, dividend: number): boolean
  return divisor ~= 0 and (dividend % divisor == 0)
end

local function probeSideEffect(): boolean
  probeCount += 1
  return true
end

local dividesZero = safeDivides(0, 10)
local shortCircuited = true or probeSideEffect()

assert(dividesZero == false)
assert(shortCircuited == true and probeCount == 0)
print(dividesZero, shortCircuited, probeCount)
