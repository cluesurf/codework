[indent=4]

class BankAccount : Object
    prop readonly owner : string
    prop balance : int

    construct (owner : string, balance : int)
        _owner = owner
        _balance = balance

    def deposit (amount : int) : int
        _balance += amount
        return _balance

init
    var ada = new BankAccount ("Ada", 100)
    var bob = new BankAccount ("Bob", 100)
    ada.deposit (50)
    print ("%s=%d %s=%d", ada.owner, ada.balance, bob.owner, bob.balance)
