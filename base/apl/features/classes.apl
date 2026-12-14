⍝ Dyalog APL :Class defines encapsulated instances created with ⎕NEW.
:Class BankAccount
  :Field Public owner
  :Field Public balance

  ∇ Make (ownerName initialBalance)
    :Access Public
    :Implements Constructor
    owner ← ownerName
    balance ← initialBalance
  ∇

  ∇ updated ← Deposit amount
    :Access Public
    balance +← amount
    updated ← balance
  ∇
:EndClass

alice ← ⎕NEW BankAccount ('Alice' 100)
bob ← ⎕NEW BankAccount ('Bob' 20)
updatedAlice ← alice.Deposit 50   ⍝ 150 (bob.balance remains 20)
