mod code;

use code::{init_state, get_greeting, get_version};

#[test]
fn test_hello_state_initial_values() {
    let state = init_state();
    assert(get_greeting(@state) == 'Hello, world!', 'greeting mismatch');
    assert(get_version(@state) == 1_u32, 'version mismatch');
}

#[test]
fn test_hello_state_determinism() {
    let first = init_state();
    let second = init_state();
    assert(first == second, 'state must be deterministic');
}
