data class ServerOptions(
    val host: String = "localhost",
    val port: Int = 8080,
    val tls: Boolean = false,
)

fun main() {
    val options = ServerOptions(port = 9000)
    println(options)
}
