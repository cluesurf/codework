--!strict
local function sumPositive(items: { number }): number
  local total = 0
  for _, value in items do
    if value < 0 then
      continue
    end
    total += value
  end
  return total
end

assert(sumPositive({ 3, -1, 4, -2, 5 }) == 12)
assert(sumPositive({ -5, -1 }) == 0)
print(sumPositive({ 3, -1, 4, -2, 5 }), sumPositive({ -5, -1 }))
