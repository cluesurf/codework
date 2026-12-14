function addTenLocally(amount) {
    amount = amount + 10;
    return amount;
}

local price = 50;
local updated = addTenLocally(price);
print("returned=" + updated + " price=" + price + "\n");
