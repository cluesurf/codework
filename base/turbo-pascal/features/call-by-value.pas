program CallByValue;

function AddTenLocally(amount: Integer): Integer;
begin
  amount := amount + 10;
  AddTenLocally := amount;
end;

var
  price, updated: Integer;
begin
  price := 50;
  updated := AddTenLocally(price);
  WriteLn(updated, ' ', price); { 60 50 }
end.
