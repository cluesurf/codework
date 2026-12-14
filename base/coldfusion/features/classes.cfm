component {
    public BankAccount function init(required string owner, required numeric balance) {
        this.owner = owner;
        this.balance = balance;
        return this;
    }

    public numeric function deposit(required numeric amount) {
        this.balance += amount;
        return this.balance;
    }
}
// Usage:
// ada = new BankAccount("Ada", 100); lin = new BankAccount("Lin", 100);
// ada.deposit(50); // ada.balance == 150, lin.balance == 100
