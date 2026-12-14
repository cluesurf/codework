class BankAccount(shared String owner, shared variable Integer balance) {
    shared Integer deposit(Integer amount) {
        balance += amount;
        return balance;
    }
}

shared void run() {
    value alice = BankAccount("Alice", 100);
    value bob = BankAccount("Bob", 20);
    print(alice.deposit(50));
    print(bob.balance);
}
