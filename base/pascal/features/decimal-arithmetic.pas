{$mode objfpc}{$H+}
program DecimalArithmetic;

var
  First, Second, Expected, Price, Total: Currency;
begin
  First := 0.1;
  Second := 0.2;
  Expected := 0.3;
  Price := 19.99;
  Total := Price * 3;
  WriteLn('0.1 + 0.2 = 0.3 -> ', (First + Second) = Expected);
  WriteLn('19.99 * 3 = ', Total:0:2);
end.
