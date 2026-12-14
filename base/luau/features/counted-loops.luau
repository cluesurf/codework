--!strict
local function sumSquares(startValue: number, endValue: number): number
  local total = 0
  for i = startValue, endValue, 1 do
    total += i * i
  end
  return total
end

assert(sumSquares(1, 5) == 55)
assert(sumSquares(1, 3) == 14)
print(sumSquares(1, 5), sumSquares(1, 3))
