class CallByValue {
    // Xtend method parameters are final copies passed by value.
    def static int addTenLocally(int amount) {
        var localAmount = amount
        localAmount = localAmount + 10
        localAmount
    }

    def static void main(String[] args) {
        val price = 50
        val adjusted = addTenLocally(price)
        println(adjusted) // 60
        println(price)    // 50
    }
}
