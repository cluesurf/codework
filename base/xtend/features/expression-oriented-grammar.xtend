class ExpressionOrientedGrammar {
    def static String parity(int value) {
        val label = if (value % 2 == 0) "even" else "odd"
        label
    }

    def static void main(String[] args) {
        println(parity(4)) // even
        println(parity(7)) // odd
    }
}
