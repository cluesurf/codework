setClass("BankAccount", slots = c(owner = "character", balance = "numeric"))
setGeneric("deposit", function(account, amount) standardGeneric("deposit"))
setMethod("deposit", "BankAccount", function(account, amount) {
  account@balance <- account@balance + amount
  account
})

ada <- new("BankAccount", owner = "Ada", balance = 100)
ben <- new("BankAccount", owner = "Ben", balance = 100)
ada <- deposit(ada, 50)
c(ada@balance, ben@balance)
