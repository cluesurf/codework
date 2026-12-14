func connect(host: String, port: Int, tls: Bool) -> String {
    let scheme = tls ? "https" : "http"
    return "\(scheme)://\(host):\(port)"
}

// Swift requires explicit argument labels matching the declared parameter order.
let endpoint = connect(host: "example.com", port: 443, tls: true)
print(endpoint)
