class ThreeClauseLoops {
    def static int sumPowersBelow(int limit) {
        var total = 0
        for (var x = 1; x < limit; x *= 2) {
            total += x
        }
        total
    }

    def static void main(String[] args) {
        println(sumPowersBelow(100)) // 127
        println(sumPowersBelow(10))  // 15
    }
}
