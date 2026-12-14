def main(): Unit \ IO =
    let port = 8080;
    let nextPort = port + 1;
    // Reassigning `port = 9090` is a compile-time error: Flix bindings are immutable.
    println(nextPort)
