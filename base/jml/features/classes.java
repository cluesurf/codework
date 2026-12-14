class Classes {
    static class BankAccount {
        final String owner;
        /*@ spec_public @*/ int balance;

        //@ requires initialBalance >= 0;
        //@ ensures this.balance == initialBalance;
        BankAccount(String owner, int initialBalance) {
            this.owner = owner;
            this.balance = initialBalance;
        }

        //@ requires amount >= 0;
        //@ assignable balance;
        //@ ensures balance == \old(balance) + amount && \result == balance;
        int deposit(int amount) {
            balance += amount;
            return balance;
        }
    }

    public static void main(String[] args) {
        BankAccount alice = new BankAccount("Alice", 100);
        BankAccount bob = new BankAccount("Bob", 20);
        System.out.println(alice.deposit(50) + " " + bob.balance);
    }
}
