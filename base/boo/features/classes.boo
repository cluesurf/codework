class BankAccount:
    [Getter(Owner)]
    private final _owner as string

    [Getter(Balance)]
    private _balance as int

    def constructor(owner as string, balance as int):
        _owner = owner
        _balance = balance

    def deposit(amount as int) as int:
        _balance += amount
        return _balance

alice = BankAccount("Alice", 100)
bob = BankAccount("Bob", 20)
print(alice.deposit(50))  # 150
print(bob.Balance)        # 20
