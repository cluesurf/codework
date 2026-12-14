// Move.toml:
// [package]
// name = "greet-cli"
// edition = "2024.beta"
//
// [addresses]
// greet_cli = "0x0"
//
// Build package bytecode directly via `sui move build` (or `aptos move compile`).
module greet_cli::main {
    public fun greet(): vector<u8> {
        b"Hello from greet-cli"
    }

    #[test]
    fun test_greet_cli() {
        assert!(greet() == b"Hello from greet-cli", 0);
    }
}
