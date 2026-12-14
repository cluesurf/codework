shared void run() {
    Integer port = 8080;
    Integer nextPort = port + 1;
    // port = 9090; // Compile-time error: port is not annotated variable
    print(nextPort);
}
