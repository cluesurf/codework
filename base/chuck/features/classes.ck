class BankAccount {
    string owner;
    int balance;

    fun int deposit(int amount) {
        amount +=> balance;
        return balance;
    }
}

BankAccount ada;
"Ada" => ada.owner; 100 => ada.balance;
BankAccount ben;
"Ben" => ben.owner; 100 => ben.balance;
<<< ada.deposit(50), ben.balance >>>; // 150 100
