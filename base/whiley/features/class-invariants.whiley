type Account is {int balance} where balance >= 0
type nat is (int x) where x >= 0

function deposit(Account a, nat n) -> (Account r)
ensures r.balance == a.balance + n:
    return {balance: a.balance + n}

function withdraw(Account a, nat n) -> (Account r)
requires n <= a.balance
ensures r.balance == a.balance - n:
    return {balance: a.balance - n}

public export method test():
    Account acc = {balance: 100}
    acc = withdraw(deposit(acc, 50), 40)
    assume acc.balance == 110
