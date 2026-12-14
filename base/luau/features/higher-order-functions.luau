--!strict
local function applyTwice(transform: (number) -> number, value: number): number
  return transform(transform(value))
end

local added = applyTwice(function(x: number): number
  return x + 3
end, 4)

local doubled = applyTwice(function(x: number): number
  return x * 2
end, 3)

assert(added == 10 and doubled == 12)
print(added, doubled)
