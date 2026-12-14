class ImmutableBindings {
    def static void main(String[] args) {
        val port = 8080
        val nextPort = port + 1
        // port = 9090 // compile error: assignment to final variable
        println(nextPort) // 8081
    }
}
