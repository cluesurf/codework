LOCAL acctA, acctB
acctA = CREATEOBJECT("BankAccount", "Ada", 100)
acctB = CREATEOBJECT("BankAccount", "Ben", 100)
? acctA.deposit(50)  && 150
? acctB.balance      && 100

DEFINE CLASS BankAccount AS Custom
  owner = ""
  balance = 0
  PROCEDURE Init(cOwner, nBalance)
    THIS.owner = cOwner
    THIS.balance = nBalance
  ENDPROC
  FUNCTION deposit(amount)
    THIS.balance = THIS.balance + amount
    RETURN THIS.balance
  ENDFUNC
ENDDEFINE
