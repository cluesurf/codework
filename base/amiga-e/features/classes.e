OBJECT bankAccount
  owner:PTR TO CHAR
  balance:LONG
ENDOBJECT

PROC deposit(amount) OF bankAccount
  self.balance := self.balance + amount
ENDPROC self.balance

PROC main()
  DEF a:PTR TO bankAccount, b:PTR TO bankAccount
  NEW a; a.owner := 'Ada'; a.balance := 100
  NEW b; b.owner := 'Grace'; b.balance := 200
  a.deposit(50)
  WriteF('\d \d\n', a.balance, b.balance)
  END a; END b
ENDPROC
