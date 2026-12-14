MODULE Classes;

TYPE
  BankAccount = OBJECT
    owner: TEXT;
    balance: INTEGER;
  METHODS
    deposit (amount: INTEGER): INTEGER := Deposit;
  END;

PROCEDURE Deposit (self: BankAccount; amount: INTEGER): INTEGER =
BEGIN
  self.balance := self.balance + amount;
  RETURN self.balance;
END Deposit;

VAR
  alice := NEW (BankAccount, owner := "Alice", balance := 100);
  bob := NEW (BankAccount, owner := "Bob", balance := 20);
BEGIN
  EVAL alice.deposit (50);
  <* ASSERT alice.balance = 150 *>
  <* ASSERT bob.balance = 20 *>
END Classes.
