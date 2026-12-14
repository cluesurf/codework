module codework::hello_state {
    struct HelloState has copy, drop, store {
        greeting: vector<u8>,
        version: u64,
    }

    public fun init(): HelloState {
        HelloState {
            greeting: b"Hello, world!",
            version: 1,
        }
    }

    public fun greeting(state: &HelloState): vector<u8> {
        state.greeting
    }

    public fun version(state: &HelloState): u64 {
        state.version
    }
}
