--!strict
local function swap(first: number, second: number): (number, number)
  local a, b = first, second
  a, b = b, a
  return a, b
end

local swappedA, swappedB = swap(1, 2)
assert(swappedA == 2 and swappedB == 1)
print(swappedA, swappedB)
