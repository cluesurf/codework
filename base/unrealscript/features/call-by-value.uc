class PricingDemo extends Object;

function int AddTenLocally(int Amount) {
    Amount = Amount + 10;
    return Amount;
}

function Run() {
    local int Price, Updated;
    Price = 50;
    Updated = AddTenLocally(Price);
}
