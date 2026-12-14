func deposit(into accountBalance: inout Int, amount: Int) {
    accountBalance += amount
}

func transfer(from source: inout Int, to target: inout Int, amount: Int) {
    source -= amount
    target += amount
}

var balance = 100
deposit(into: &balance, amount: 40)
// transfer(from: &balance, to: &balance, amount: 10) // rejected: overlapping inout access
print(balance)
