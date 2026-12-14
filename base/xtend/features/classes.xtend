class BankAccount {
    public val String owner
    public var int balance

    new(String owner, int balance) {
        this.owner = owner
        this.balance = balance
    }

    def int deposit(int amount) {
        balance += amount
        balance
    }
}

class ClassesDemo {
    def static void main(String[] args) {
        val alice = new BankAccount("Alice", 100)
        val bob = new BankAccount("Bob", 20)
        println(alice.deposit(50)) // 150
        println(bob.balance)       // 20
    }
}
