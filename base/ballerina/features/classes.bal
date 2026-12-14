import ballerina/io;

class BankAccount {
    public final string owner;
    public int balance;

    function init(string owner, int balance) {
        self.owner = owner;
        self.balance = balance;
    }

    public function deposit(int amount) returns int {
        self.balance += amount;
        return self.balance;
    }
}

public function main() {
    BankAccount alice = new ("Alice", 100);
    BankAccount bob = new ("Bob", 20);
    io:println(alice.deposit(50));
    io:println(bob.balance);
}
