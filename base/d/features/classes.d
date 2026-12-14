import std.stdio : writeln;

class BankAccount {
    string owner;
    int balance;

    this(string owner, int balance) {
        this.owner = owner;
        this.balance = balance;
    }

    int deposit(int amount) {
        balance += amount;
        return balance;
    }
}

void main() {
    auto alice = new BankAccount("Alice", 100);
    auto bob = new BankAccount("Bob", 20);
    writeln(alice.deposit(50), " ", bob.balance);
}
