func connect(host!: String, port!: Int64, tls!: Bool): String {
    let scheme = if (tls) { "https" } else { "http" }
    return "${scheme}://${host}:${port}"
}

main() {
    println(connect(tls: true, port: 443, host: "example.com"))
}
