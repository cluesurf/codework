bank_account := class:
    Owner : string
    var Balance : int = 0

    Deposit(Amount : int) : int =
        set Balance += Amount
        Balance

RunAccounts() : tuple(int, int) =
    Alice := bank_account{Owner := "Alice", Balance := 100}
    Bob := bank_account{Owner := "Bob", Balance := 20}
    UpdatedAlice := Alice.Deposit(50)
    # UpdatedAlice is 150 while Bob.Balance remains 20.
    (UpdatedAlice, Bob.Balance)
