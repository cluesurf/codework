terra addTenLocally(amount : int) : int
    amount = amount + 10
    return amount
end

terra checkCallByValue() : {int, int}
    var price : int = 50
    var updated = addTenLocally(price)
    return updated, price
end

local res = checkCallByValue()
print(res._0, res._1)
