BankAccount <: object(owner:string, balance:integer = 0)

[deposit(acc:BankAccount, amount:integer) : integer ->
  acc.balance :+ amount,
  acc.balance]

[main() : void ->
  let a := BankAccount(owner = "Ada", balance = 100),
      b := BankAccount(owner = "Ben", balance = 20) in
    (deposit(a, 50),
     printf("a=~A b=~A\n", a.balance, b.balance))]
