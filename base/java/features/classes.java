public class Classes {
    static class BankAccount {
        final String owner;
        int balance;

        BankAccount(String owner, int balance) {
            this.owner = owner;
            this.balance = balance;
        }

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
