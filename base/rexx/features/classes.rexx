/* Object-oriented classes in ooREXX via ::class and ::method directives */
alice = .BankAccount~new("Alice", 100)
bob = .BankAccount~new("Bob", 20)

say alice~deposit(50)
say bob~balance
exit 0

::class BankAccount
::attribute owner get
::attribute balance get

::method init
  expose owner balance
  use strict arg owner, balance

::method deposit
  expose balance
  use strict arg amount
  balance = balance + amount
  return balance
