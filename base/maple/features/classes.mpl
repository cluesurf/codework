# Modules with option object define reusable classes with independent instance state.
module BankAccount()
    option object;
    export owner := "", balance := 0;

    export ModuleCopy::static := proc(self::BankAccount, proto::BankAccount, init_owner::string, init_balance::numeric)
        self:-owner := init_owner;
        self:-balance := init_balance;
    end proc;

    export Deposit := proc(amount::numeric)
        balance := balance + amount;
        return balance;
    end proc;
end module:

alice := Object(BankAccount, "Alice", 100):
bob := Object(BankAccount, "Bob", 20):
print(alice:-Deposit(50)); # 150
print(bob:-balance);       # 20
