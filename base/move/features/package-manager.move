// Move.toml:
// [package]
// name = "hello-demo"
// edition = "2024.beta"
//
// [addresses]
// hello_demo = "0x0"
//
// Build and test with the built-in package manager: `sui move build` / `move build`
module hello_demo::main {
    public fun greeting(): vector<u8> {
        b"hello-demo"
    }

    #[test]
    fun test_package_builds() {
        assert!(greeting() == b"hello-demo", 0);
    }
}
