class HigherOrderFunctions {
    def static int applyTwice((int)=>int transform, int value) {
        transform.apply(transform.apply(value))
    }

    def static void main(String[] args) {
        println(applyTwice([x | x + 3], 4)) // 10
        println(applyTwice([x | x * 2], 3)) // 12
    }
}
