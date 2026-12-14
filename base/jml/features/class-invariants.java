class ClassInvariants {
    static class Account {
        /*@ spec_public @*/ private int balance;

        //@ public invariant balance >= 0;

        //@ requires initial >= 0;
        //@ ensures balance == initial;
        Account(int initial) { this.balance = initial; }

        //@ requires amount >= 0;
        //@ assignable balance;
        //@ ensures balance == \old(balance) + amount;
        void deposit(int amount) { balance += amount; }

        //@ requires amount >= 0 && amount <= balance;
        //@ assignable balance;
        //@ ensures balance == \old(balance) - amount;
        void withdraw(int amount) { balance -= amount; }
    }

    public static void main(String[] args) {
        Account account = new Account(10);
        account.withdraw(4);
        System.out.println(account.balance);
    }
}
