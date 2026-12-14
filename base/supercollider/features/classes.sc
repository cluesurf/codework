BankAccount {
    var <owner, <balance;

    *new { |owner, balance = 0|
        ^super.newCopyArgs(owner, balance)
    }

    deposit { |amount|
        balance = balance + amount;
        ^balance
    }
}

// var a = BankAccount("Ada", 100); var b = BankAccount("Lin", 20);
// [a.deposit(50), b.balance].postln; // [150, 20]
