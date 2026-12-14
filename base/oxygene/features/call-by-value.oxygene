namespace CallByValueDemo;

method AddTenLocally(amount: Integer): Integer;
begin
  amount := amount + 10;
  exit amount;
end;

method Run: tuple of (Integer, Integer);
begin
  var price := 50;
  var returned := AddTenLocally(price);
  exit (returned, price);
end;

end.
