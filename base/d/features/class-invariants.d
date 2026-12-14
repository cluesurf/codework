import std.stdio : writeln;

class Account {
    private int balance;

    invariant (balance >= 0);

    this(int initialBalance)
    in (initialBalance >= 0) {
        balance = initialBalance;
    }

    int currentBalance() const {
        return balance;
    }

    void deposit(int amount)
    in (amount >= 0) {
        balance += amount;
    }

    void withdraw(int amount)
    in (amount >= 0 && amount <= balance) {
        balance -= amount;
    }
}

void main() {
    auto account = new Account(10);
    account.withdraw(4);
    writeln(account.currentBalance());
}
