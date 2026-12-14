// `move build` compiles this module into verified, portable `.mv` Move bytecode
// executed inside the deterministic Move Virtual Machine (`move test`).
module demo::hello_vm {
    public fun hello(): vector<u8> {
        b"Hello, Ada!"
    }

    #[test]
    fun test_hello_vm() {
        assert!(hello() == b"Hello, Ada!", 0);
    }
}
