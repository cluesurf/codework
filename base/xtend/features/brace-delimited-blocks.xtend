class BraceDelimitedBlocks {
    def static int clamp(int value, int low, int high) {
        if (value < low) {
            return low
        }
        if (value > high) {
            return high
        }
        return value
    }

    def static void main(String[] args) {
        println(clamp(15, 0, 10)) // 10
        println(clamp(-3, 0, 10)) // 0
        println(clamp(7, 0, 10))  // 7
    }
}
