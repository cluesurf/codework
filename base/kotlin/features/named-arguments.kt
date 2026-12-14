fun connect(host: String, port: Int, tls: Boolean): String =
    "${if (tls) "https" else "http"}://$host:$port"

fun main() {
    println(connect(tls = true, port = 443, host = "example.com"))
}
