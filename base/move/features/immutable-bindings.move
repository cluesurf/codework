module demo::immutable_bindings {
    public fun next_port(): u16 {
        let port: u16 = 8080;
        let next = port + 1;
        // Reassigning `port = 9090;` is rejected because `port` is not `mut`.
        next
    }

    #[test]
    fun test_immutable_binding() {
        assert!(next_port() == 8081, 0);
    }
}
