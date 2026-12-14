--!strict
local function applyToTen(transform: (number) -> number): number
  return transform(10)
end

-- Parameter `x` checks inward against `number`; the call synthesizes `number`.
local incremented = applyToTen(function(x)
  return x + 1
end)
local doubled = applyToTen(function(x)
  return x * 2
end)

assert(incremented == 11 and doubled == 20)
print(incremented, doubled)
