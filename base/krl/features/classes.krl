[BankAccount UNIT Basic
  <owner (a String)>
  <balance (a Integer (DEFAULT 0))>
  <deposit (LAMBDA (self amount)
    (SETVALUE self 'balance (IPLUS (GETVALUE self 'balance) amount))
    (GETVALUE self 'balance))>]

[AliceAccount UNIT Individual
  <SELF (a BankAccount with owner = "Alice" balance = 100)>]

[BobAccount UNIT Individual
  <SELF (a BankAccount with owner = "Bob" balance = 100)>]

(LIST (SEND 'AliceAccount 'deposit 50)
      (GETVALUE 'BobAccount 'balance)) ; => (150 100)
