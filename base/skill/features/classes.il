; SKILL++ CLOS-style class with instance slots and deposit method
defclass(BankAccount ()
  ((owner @initarg owner)
   (balance @initarg balance @initform 0)))

defgeneric(deposit (acct amount))
defmethod(deposit ((acct BankAccount) amount)
  acct->balance = acct->balance + amount
)

let((a b)
  a = makeInstance('BankAccount ?owner "Ada" ?balance 100)
  b = makeInstance('BankAccount ?owner "Lin" ?balance 20)
  deposit(a 50)
  printf("a=%d b=%d\n" a->balance b->balance)
)
