type BankAccount(owner: string, initialBalance: int) =
    let mutable balance = initialBalance
    member _.Owner = owner
    member _.Balance = balance
    member _.Deposit(amount: int) =
        balance <- balance + amount
        balance

let alice = BankAccount("Alice", 100)
let bob = BankAccount("Bob", 20)

printfn "alice=%d" (alice.Deposit(50))
printfn "bob=%d" bob.Balance
