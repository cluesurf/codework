fun addTenLocally(amount: Int): Int {
    var localAmount = amount
    localAmount += 10
    return localAmount
}

fun main() {
    val price = 50
    val updated = addTenLocally(price)
    println("returned=$updated, price=$price")
    println("returned=${addTenLocally(0)}, price=0")
}
