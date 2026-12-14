MODULE CallByValue;

PROCEDURE AddTenLocally (VALUE amount: INTEGER): INTEGER =
BEGIN
  amount := amount + 10;
  RETURN amount;
END AddTenLocally;

VAR
  price: INTEGER := 50;
  updated: INTEGER;
BEGIN
  updated := AddTenLocally (price);
  EVAL updated;
END CallByValue.
