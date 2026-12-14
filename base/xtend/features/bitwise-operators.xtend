class BitwiseOperators {
    def static void main(String[] args) {
        val maskA = 0xC // binary 1100 (12)
        val maskB = 0xA // binary 1010 (10)
        val andBits = maskA.bitwiseAnd(maskB)
        val orBits = maskA.bitwiseOr(maskB)
        val xorBits = maskA.bitwiseXor(maskB)
        val notBits = maskA.bitwiseNot.bitwiseAnd(0xF)
        println(andBits) // 8
        println(orBits)  // 14
        println(xorBits) // 6
        println(notBits) // 3
    }
}
