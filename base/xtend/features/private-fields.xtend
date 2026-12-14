class SecretCounter {
    private var int count = 0

    def int next() {
        count += 1
        count
    }
}

class PrivateFields {
    def static void main(String[] args) {
        val counter = new SecretCounter
        println(counter.next()) // 1
        println(counter.next()) // 2
        // counter.count // compile error: field count is not visible
    }
}
