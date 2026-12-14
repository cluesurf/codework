class ShortCircuitLogic {
    var int probeCount = 0

    def boolean safeDivides(int divisor, int dividend) {
        divisor != 0 && (dividend % divisor == 0)
    }

    def boolean probeSideEffect() {
        probeCount += 1
        true
    }

    def static void main(String[] args) {
        val demo = new ShortCircuitLogic
        val divides = demo.safeDivides(0, 10)
        val skipped = true || demo.probeSideEffect()
        println(divides)         // false
        println(skipped)         // true
        println(demo.probeCount) // 0
    }
}
