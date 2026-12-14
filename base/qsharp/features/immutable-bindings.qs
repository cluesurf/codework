namespace Example {
    @EntryPoint()
    function Main() : Int {
        let port = 8080;
        let nextPort = port + 1;
        // set port = 9090; // compile error: cannot assign to immutable binding
        return nextPort;
    }
}
