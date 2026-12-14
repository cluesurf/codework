public class BankAccount {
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

    public static int[] run() {
        BankAccount ada = new BankAccount("Ada", 100);
        BankAccount bob = new BankAccount("Bob", 100);
        ada.deposit(50);
        return new int[] { ada.balance, bob.balance }; // { 150, 100 }
    }
}
