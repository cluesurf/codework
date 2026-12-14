import FixedPoint::*;

typedef FixedPoint#(11, 8) Money;

Money a = fromReal(12.50);
Money b = fromReal(3.75);
Money total = a + b;                       // 16.25
Money doubled = fromReal(10.00) * fromInt(2); // 20.00
