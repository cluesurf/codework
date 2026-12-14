class NullCoalescing {
    def static int resolveTimeout(Integer timeout) {
        timeout ?: 30
    }

    def static void main(String[] args) {
        println(resolveTimeout(null)) // 30
        println(resolveTimeout(0))    // 0
        println(resolveTimeout(10))   // 10
    }
}
