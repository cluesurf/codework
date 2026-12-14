class RangesDemo {
    def static int sumEvenRange(int start, int end, int step) {
        var total = 0
        for (value : (start..end).withStep(step)) {
            total += value
        }
        total
    }

    def static void main(String[] args) {
        println(sumEvenRange(2, 10, 2)) // 30
    }
}
