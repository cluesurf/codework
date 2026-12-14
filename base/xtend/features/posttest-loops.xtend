class PosttestLoops {
    def static int countDigits(int n) {
        var remaining = Math.abs(n)
        var digits = 0
        do {
            digits += 1
            remaining = remaining / 10
        } while (remaining > 0)
        digits
    }

    def static void main(String[] args) {
        println(countDigits(0))    // 1
        println(countDigits(4096)) // 4
    }
}
