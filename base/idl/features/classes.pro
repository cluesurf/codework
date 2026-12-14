PRO BankAccount__define
  COMPILE_OPT idl2
  void = { BankAccount, owner: '', balance: 0L }
END

FUNCTION BankAccount::Init, owner, balance
  COMPILE_OPT idl2
  self.owner = owner
  self.balance = balance
  RETURN, 1
END

FUNCTION BankAccount::Deposit, amount
  COMPILE_OPT idl2
  self.balance += amount
  RETURN, self.balance
END

FUNCTION BankAccount::GetBalance
  COMPILE_OPT idl2
  RETURN, self.balance
END

alice = OBJ_NEW('BankAccount', 'Alice', 100L)
bob = OBJ_NEW('BankAccount', 'Bob', 20L)
PRINT, alice.Deposit(50L), bob.GetBalance()
END
