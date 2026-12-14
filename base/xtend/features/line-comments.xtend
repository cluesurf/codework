class LineComments {
    // Doubles an integer by multiplying it by two.
    def static int doubleValue(int n) {
        return 2 * n // multiply input by 2
    }

    def static void main(String[] args) {
        println(doubleValue(6))  // 12
        println(doubleValue(-3)) // -6
    }
}
