mata:
class BankAccount {
    public:
        string scalar owner
        real scalar balance
        real scalar deposit(real scalar amount)
}

real scalar BankAccount::deposit(real scalar amount)
{
    balance = balance + amount
    return(balance)
}

class BankAccount scalar a, b
a.owner = "Ada"; a.balance = 100
b.owner = "Ben"; b.balance = 100
a.deposit(50)
a.balance, b.balance
end
