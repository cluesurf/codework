access(all) fun main(): Int {
    let port: Int = 8080
    let nextPort: Int = port + 1

    // Attempting `port = 9090` is a compile-time error ("cannot assign to constant").
    return nextPort
}
