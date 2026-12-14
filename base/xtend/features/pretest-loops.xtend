class PretestLoops {
    def static int halvings(int n) {
        var current = n
        var steps = 0
        while (current > 1) {
            current = current / 2
            steps += 1
        }
        steps
    }

    def static void main(String[] args) {
        println(halvings(16)) // 4
        println(halvings(1))  // 0
    }
}
