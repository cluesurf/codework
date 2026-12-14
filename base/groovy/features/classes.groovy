class BankAccount {
    final String owner
    int balance

    BankAccount(String owner, int balance) {
        this.owner = owner
        this.balance = balance
    }

    int deposit(int amount) {
        balance += amount
        return balance
    }
}

def alice = new BankAccount('Alice', 100)
def bob = new BankAccount('Bob', 20)
assert alice.deposit(50) == 150
assert bob.balance == 20
println([alice.balance, bob.balance])
