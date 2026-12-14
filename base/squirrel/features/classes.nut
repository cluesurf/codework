class BankAccount {
    owner = null;
    balance = 0;
    constructor(owner, balance) {
        this.owner = owner;
        this.balance = balance;
    }
    function deposit(amount) {
        balance += amount;
        return balance;
    }
}

local ada = BankAccount("Ada", 100);
local linus = BankAccount("Linus", 100);
ada.deposit(50);
print(ada.balance + ", " + linus.balance + "\n");
