public class BankAccount {
    public String owner;
    public Decimal balance;

    public BankAccount(String owner, Decimal balance) {
        this.owner = owner;
        this.balance = balance;
    }

    public Decimal deposit(Decimal amount) {
        this.balance += amount;
        return this.balance;
    }

    public static List<Decimal> demo() {
        BankAccount ada = new BankAccount('Ada', 100);
        BankAccount ben = new BankAccount('Ben', 100);
        ada.deposit(50);
        return new List<Decimal>{ ada.balance, ben.balance };
    }
}
