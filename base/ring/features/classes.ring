class BankAccount
    owner = ""
    balance = 0
    func init(name, opening)
        owner = name
        balance = opening
    func deposit(amount)
        balance += amount
        return balance

alice = new BankAccount("Alice", 100)
bob = new BankAccount("Bob", 100)
see alice.deposit(50) + nl
see bob.balance + nl
