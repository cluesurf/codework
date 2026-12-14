pub struct HelloState {
    pub greeting: [u8; 13],
    pub version: u32,
}

pub fn init_state() -> HelloState {
    HelloState {
        greeting: *b"Hello, world!",
        version: 1,
    }
}

pub fn greeting_matches(state: HelloState, expected: [u8; 13]) -> bool {
    state.greeting == expected
}
