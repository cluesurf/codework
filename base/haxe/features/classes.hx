class BankAccount {
    public final owner:String;
    public var balance:Int;

    public function new(owner:String, balance:Int) {
        this.owner = owner;
        this.balance = balance;
    }

    public function deposit(amount:Int):Int {
        balance += amount;
        return balance;
    }
}

class Main {
    static function main() {
        final alice = new BankAccount("Alice", 100);
        final bob = new BankAccount("Bob", 20);
        trace(alice.deposit(50));
        trace(bob.balance);
    }
}
