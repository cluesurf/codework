mod code;

use code::{init_state, greeting_matches};

fn main(expected: pub [u8; 13]) -> pub u32 {
    let state = init_state();
    assert(greeting_matches(state, expected));
    state.version
}

#[test]
fn test_initial_greeting() {
    let state = init_state();
    assert(state.greeting == *b"Hello, world!");
    assert(state.version == 1);
}

#[test]
fn test_deterministic_init() {
    let first = init_state();
    let second = init_state();
    assert(first.greeting == second.greeting);
    assert(first.version == second.version);
}
