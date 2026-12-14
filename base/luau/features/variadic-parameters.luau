--!strict
local function sumAll(...: number): number
  local total = 0
  for _, value in { ... } do
    total += value
  end
  return total
end

assert(sumAll(1, 2, 3, 4) == 10)
assert(sumAll() == 0)
print(sumAll(1, 2, 3, 4), sumAll())
