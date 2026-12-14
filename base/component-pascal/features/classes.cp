MODULE ClassesDemo;

  TYPE
    BankAccount* = POINTER TO RECORD
      owner*: ARRAY 32 OF CHAR;
      balance*: INTEGER
    END;

  PROCEDURE (a: BankAccount) Deposit* (amount: INTEGER): INTEGER, NEW;
  BEGIN
    INC(a.balance, amount);
    RETURN a.balance
  END Deposit;

  PROCEDURE Verify* (): BOOLEAN;
    VAR a1, a2: BankAccount; updated: INTEGER;
  BEGIN
    NEW(a1); a1.owner := "Ada"; a1.balance := 100;
    NEW(a2); a2.owner := "Grace"; a2.balance := 100;
    updated := a1.Deposit(50);
    RETURN (updated = 150) & (a2.balance = 100)
  END Verify;

END ClassesDemo.
