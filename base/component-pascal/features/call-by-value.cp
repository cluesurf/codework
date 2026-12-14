MODULE CallByValue;

  PROCEDURE AddTenLocally* (amount: INTEGER): INTEGER;
  BEGIN
    amount := amount + 10;
    RETURN amount
  END AddTenLocally;

  PROCEDURE Verify* (): BOOLEAN;
    VAR price, updated: INTEGER;
  BEGIN
    price := 50;
    updated := AddTenLocally(price);
    RETURN (updated = 60) & (price = 50)
  END Verify;

END CallByValue.
