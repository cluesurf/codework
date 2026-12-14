fn deposit(mut account_balance: Int, amount: Int):
    account_balance += amount


fn transfer(mut source: Int, mut target: Int, amount: Int):
    source -= amount
    target += amount


fn main():
    var balance = 100
    deposit(balance, 40)
    print(balance)
    # transfer(balance, balance, 10) fails at compile time due to aliased `mut` access.
