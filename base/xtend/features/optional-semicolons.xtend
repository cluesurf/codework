class OptionalSemicolons {
    def static int sumPair(int a, int b) {
        val left = a + 1
        val right = b + 1
        left + right
    }

    def static void main(String[] args) {
        println(sumPair(3, 4)) // 9
        println(sumPair(0, 0)) // 2
    }
}
