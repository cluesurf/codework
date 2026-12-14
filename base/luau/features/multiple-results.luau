--!strict
local function divmod(dividend: number, divisor: number): (number, number)
  return dividend // divisor, dividend % divisor
end

local quotient, remainder = divmod(17, 5)
assert(quotient == 3 and remainder == 2)
print(quotient, remainder)
