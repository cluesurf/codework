% Fixed-Point Designer scales values at exact 0.01 resolution via numerictype and fi
moneyType = numerictype(true, 32, 0.01, 0);

first = fi(12.50, moneyType);
second = fi(3.75, moneyType);
subtotal = first + second;

unit = fi(10.00, moneyType);
doubled = unit * 2;

assert(double(subtotal) == 16.25);
assert(double(doubled) == 20.00);
