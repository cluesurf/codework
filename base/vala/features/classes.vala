class BankAccount : Object {
    public string owner;
    public int balance;

    public BankAccount (string owner, int balance) {
        this.owner = owner;
        this.balance = balance;
    }

    public int deposit (int amount) {
        balance += amount;
        return balance;
    }
}

void main () {
    var alice = new BankAccount ("Alice", 100);
    var bob = new BankAccount ("Bob", 20);

    print ("%s: %d\n", alice.owner, alice.deposit (50));
    print ("%s: %d\n", bob.owner, bob.balance);
}
