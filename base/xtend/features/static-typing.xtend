class StaticTyping {
    def static int lineTotal(int unitPrice, int quantity) {
        unitPrice * quantity
    }

    def static void main(String[] args) {
        val total = lineTotal(15, 3)
        // lineTotal("15", 3) // compile error: type mismatch from String to int
        println(total) // 45
    }
}
