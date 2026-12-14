library(methods)

BankAccount <- setRefClass(
  "BankAccount",
  fields = list(owner = "character", balance = "numeric"),
  methods = list(
    deposit = function(amount) {
      balance <<- balance + amount
      balance
    }
  )
)

alice <- BankAccount$new(owner = "Alice", balance = 100)
bob <- BankAccount$new(owner = "Bob", balance = 20)

print(alice$deposit(50))
print(bob$balance)
