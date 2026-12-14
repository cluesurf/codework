main() {
    let port: Int64 = 8080
    let nextPort = port + 1
    // port = 9090  // compile error: cannot reassign immutable `let` binding
    println("port=${port}, nextPort=${nextPort}")
}
