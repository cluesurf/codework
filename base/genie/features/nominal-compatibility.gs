[indent=4]

struct Account
    id : int
    construct (id : int)
        this.id = id

struct Customer
    id : int
    construct (id : int)
        this.id = id

def close_account (account : Account) : int
    return account.id

init
    var account = Account (1)
    print ("closed account %d", close_account (account))
