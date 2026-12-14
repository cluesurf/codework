local function add_ten_locally(amount)
  amount = amount + 10
  return amount
end

local price = 50
local updated = add_ten_locally(price)

print(updated, price)
