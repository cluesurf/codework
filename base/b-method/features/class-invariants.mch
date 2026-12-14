MACHINE Account
VARIABLES balance
INVARIANT balance : INT & balance >= 0
INITIALISATION balance := 0
OPERATIONS
  deposit(n) =
  PRE n : NAT1
  THEN balance := balance + n END;
  withdraw(n) =
  PRE n : NAT1 & n <= balance
  THEN balance := balance - n END
END
