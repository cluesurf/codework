local function divmod(dividend, divisor)
  return dividend // divisor, dividend % divisor
end

local quotient, remainder = divmod(17, 5)
print(quotient, remainder)
