class BankAccount {
    string owner;
    int balance;

    BankAccount(const string &in owner, int balance) {
        this.owner = owner;
        this.balance = balance;
    }

    int deposit(int amount) {
        balance += amount;
        return balance;
    }
}

void main() {
    BankAccount alice("Alice", 100);
    BankAccount bob("Bob", 100);
    alice.deposit(50);
    print(alice.balance + " " + bob.balance + "\n");
}
