  PROGRAM
  MAP
  END
BankAccount CLASS,TYPE
owner         STRING(30)
balance       DECIMAL(11,2)
Deposit       PROCEDURE(DECIMAL amount),DECIMAL
            END
accA BankAccount
accB BankAccount

  CODE
  accA.owner = 'Ada'; accA.balance = 100.00
  accB.owner = 'Ben'; accB.balance = 100.00
  accA.Deposit(50.00)
  MESSAGE('A=' & accA.balance & ' B=' & accB.balance)

BankAccount.Deposit PROCEDURE(DECIMAL amount)
  CODE
  SELF.balance += amount
  RETURN SELF.balance
