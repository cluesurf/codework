structure Account where
  id : UInt64

structure Customer where
  id : UInt64

mp def closeAccount (account : Account) : UInt64 :=
  account.id

-- closeAccount { id := 1 : Customer } is rejected by nominal type checking
#eval closeAccount ({ id := 1 } : Account)
