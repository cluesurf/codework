class BankAccount extends Object;

var string Owner;
var int Balance;

function int Deposit(int Amount) {
    Balance += Amount;
    return Balance;
}

static function Run() {
    local BankAccount First, Second;
    First = new class'BankAccount';
    First.Owner = "Ada";
    Second = new class'BankAccount';
    Second.Owner = "Grace";
    First.Deposit(50);
}
