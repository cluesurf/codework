program StaticTyping;

function LineTotal(unitPrice, quantity: Integer): Integer;
begin
  LineTotal := unitPrice * quantity;
end;

begin
  WriteLn(LineTotal(15, 3)); { 45 }
end.
