begin
  integer procedure addTenLocally(amount);
    value amount; integer amount;
  begin
    amount := amount + 10;
    addTenLocally := amount
  end;

  integer price, result;
  price := 50;
  result := addTenLocally(price);
  outinteger(1, result);
  outinteger(1, price)
end
