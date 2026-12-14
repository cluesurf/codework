import java.util.List

class ConditionalStatements {
    def static void recordSign(int n, List<String> log) {
        if (n > 0) {
            log.add("pos")
        } else if (n == 0) {
            log.add("zero")
        } else {
            log.add("neg")
        }
    }

    def static void main(String[] args) {
        val log = newArrayList
        recordSign(4, log)
        recordSign(0, log)
        recordSign(-9, log)
        println(log) // [pos, zero, neg]
    }
}
