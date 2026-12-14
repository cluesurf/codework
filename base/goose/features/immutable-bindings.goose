fn main() {
    let port = 8080;
    let nextPort = port + 1;
    // port = 9090; // compile error: cannot reassign immutable binding
    print(port, " ", nextPort); // 8080 8081
}
