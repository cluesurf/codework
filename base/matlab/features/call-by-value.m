% Numeric arguments pass by value so rebinding inside a callee leaves the caller intact
price = 50;
returned = addTenLocally(price);
assert(returned == 60 && price == 50);

zeroPrice = 0;
assert(addTenLocally(zeroPrice) == 10 && zeroPrice == 0);

function amount = addTenLocally(amount)
    amount = amount + 10;
end
