class BankAccount
    export init, deposit, balance
    var owner : string
    var balance : int
    procedure init (name : string, opening : int)
        owner := name
        balance := opening
    end init
    function deposit (amount : int) : int
        balance := balance + amount
        result balance
    end deposit
end BankAccount

var ada, grace : ^BankAccount
new BankAccount, ada
new BankAccount, grace
ada -> init ("Ada", 100)
grace -> init ("Grace", 200)
put ada -> deposit (50), " ", grace -> balance
