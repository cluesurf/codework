func addTenLocally(_ amount: Int) -> Int {
    var local = amount
    local = local + 10
    return local
}

let price = 50
let adjusted = addTenLocally(price)
print(adjusted, price)
print(addTenLocally(0))
