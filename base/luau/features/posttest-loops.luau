--!strict
local function countDigits(n: number): number
  local value = math.abs(n)
  local digits = 0
  repeat
    digits += 1
    value //= 10
  until value == 0
  return digits
end

assert(countDigits(0) == 1)
assert(countDigits(4096) == 4)
print(countDigits(0), countDigits(4096))
