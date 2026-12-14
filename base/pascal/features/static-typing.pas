{$mode objfpc}{$H+}
program StaticTyping;

function LineTotal(UnitPrice, Quantity: Integer): Integer;
begin
  Result := UnitPrice * Quantity;
end;

begin
  WriteLn(LineTotal(15, 3));
end.
