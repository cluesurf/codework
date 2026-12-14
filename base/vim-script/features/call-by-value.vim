vim9script

def AddTenLocally(amount: number): number
    var localAmount = amount + 10
    return localAmount
enddef

var price = 50
var updated = AddTenLocally(price)
echo [updated, price]
