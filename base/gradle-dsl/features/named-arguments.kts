fun connect(host: String, port: Int, tls: Boolean): String {
    val scheme = if (tls) "https" else "http"
    return "$scheme://$host:$port"
}

val endpoint = connect(tls = true, port = 443, host = "example.com")
println(endpoint)
