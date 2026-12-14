--!strict
local function addTenLocally(amount: number): number
  amount = amount + 10
  return amount
end

local price = 50
local adjusted = addTenLocally(price)

assert(adjusted == 60 and price == 50)
print(adjusted, price)
