--!strict
local function lineTotal(unitPrice: number, quantity: number): number
  return unitPrice * quantity
end

local total: number = lineTotal(15, 3)
assert(total == 45)
-- lineTotal("15", 3) -- Type error: string cannot be converted into number
print(total)
