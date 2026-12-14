vim9script

class BankAccount
    public var owner: string
    public var balance: number

    def new(this.owner, this.balance)
    enddef

    def Deposit(amount: number): number
        this.balance += amount
        return this.balance
    enddef
endclass

var ada = BankAccount.new('Ada', 100)
var ben = BankAccount.new('Ben', 40)
ada.Deposit(50)
echo [ada.balance, ben.balance]
