class ShiftOperators {
    def static void main(String[] args) {
        val leftShifted = 3 << 2
        val arithmeticRight = -16 >> 2
        val logicalRight = -16 >>> 2
        println(leftShifted)     // 12
        println(arithmeticRight) // -4
        println(logicalRight)    // 1073741820
    }
}
