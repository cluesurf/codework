fun main() {
    val port = 8080
    val nextPort = port + 1
    // Compile-time error: port = 9090
    println("port=$port nextPort=$nextPort")
}
