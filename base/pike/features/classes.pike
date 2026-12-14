class BankAccount {
    string owner;
    int balance;

    protected void create(string account_owner, int initial_balance) {
        owner = account_owner;
        balance = initial_balance;
    }

    int deposit(int amount) {
        balance += amount;
        return balance;
    }
}

int main() {
    BankAccount alice = BankAccount("Alice", 100);
    BankAccount bob = BankAccount("Bob", 20);
    write("alice=%d bob=%d\n", alice->deposit(50), bob->balance);
    return 0;
}
