access(all) fun connect(host: String, port: Int, tls: Bool): String {
    let scheme = tls ? "https" : "http"
    return "\(scheme)://\(host):\(port)"
}

access(all) fun main(): String {
    // Cadence enforces explicit parameter labels at the call site.
    return connect(host: "example.com", port: 443, tls: true)
}
