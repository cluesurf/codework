public class BankAccount {
    public val owner: String;
    public var balance: Long;

    public def this(owner: String, balance: Long) {
        this.owner = owner;
        this.balance = balance;
    }

    public def deposit(amount: Long): Long {
        balance += amount;
        return balance;
    }

    public static def main(args: Rail[String]) {
        val alice = new BankAccount("Alice", 100);
        val bob = new BankAccount("Bob", 20);
        Console.OUT.println(alice.deposit(50));
        Console.OUT.println(bob.balance);
    }
}
