{$mode objfpc}{$H+}
program FixedPointTypes;

uses
  SysUtils;

type
  TMoney = Currency;

function Money(Amount: Currency): TMoney;
begin
  if (Amount < 0.00) or (Amount > 1000.00) then
    raise ERangeError.Create('Amount outside 0.00..1000.00');
  Result := Amount;
end;

var
  Sum, Doubled: TMoney;
begin
  Sum := Money(12.50) + Money(3.75);
  Doubled := Money(10.00) * 2;
  WriteLn(Sum:0:2);
  WriteLn(Doubled:0:2);
end.
