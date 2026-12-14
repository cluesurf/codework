program StaticTyping;

{$APPTYPE CONSOLE}

function LineTotal(UnitPrice, Quantity: Integer): Integer;
begin
  Result := UnitPrice * Quantity;
end;

begin
  WriteLn(LineTotal(15, 3));
  // LineTotal('15', 3); // Compile error: Incompatible types 'Integer' and 'string'
end.
