class BankAccount
  let owner: String
  var balance: I64

  new create(owner': String, initial_balance: I64) =>
    owner = owner'
    balance = initial_balance

  fun ref deposit(amount: I64): I64 =>
    balance = balance + amount
    balance

actor Main
  new create(env: Env) =>
    let alice = BankAccount("Alice", 100)
    let bob = BankAccount("Bob", 20)
    env.out.print(alice.deposit(50).string()) // 150
    env.out.print(bob.balance.string())       // 20
