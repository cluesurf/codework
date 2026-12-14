structure Account where
  id : Nat

structure Customer where
  id : Nat

def closeAccount (account : Account) : String :=
  s!"closed-{account.id}"

def closedLabel : String :=
  closeAccount { id := 1 }
-- `closeAccount (Customer.mk 1)` is rejected at compile time because `Customer` is not `Account`.
