void deposit(int &inout accountBalance, int amount) {
    accountBalance += amount;
}

void transfer(int &inout source, int &inout target, int amount) {
    source -= amount;
    target += amount;
}

void main() {
    int balance = 100;
    deposit(balance, 40);
    int savings = 200;
    transfer(balance, savings, 25);
    // Passing the same variable twice as aliased &inout (transfer(balance, balance, 25)) is invalid
    print("balance=" + balance + " savings=" + savings + "\n");
}
