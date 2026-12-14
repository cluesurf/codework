program CallByValue;

{$APPTYPE CONSOLE}

function AddTenLocally(Amount: Integer): Integer;
begin
  Amount := Amount + 10;
  Result := Amount;
end;

var
  Price, Updated: Integer;
begin
  Price := 50;
  Updated := AddTenLocally(Price);
  WriteLn('returned=', Updated, ' caller=', Price);
end.
