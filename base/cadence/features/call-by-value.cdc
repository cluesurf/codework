access(all) fun addTenLocally(_ amount: Int): Int {
    var localCopy = amount
    localCopy = localCopy + 10
    return localCopy
}

access(all) fun main(): [Int] {
    var price = 50
    let raised = addTenLocally(price)
    let fromZero = addTenLocally(0)
    return [raised, price, fromZero]
}
