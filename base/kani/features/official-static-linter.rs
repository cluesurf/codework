// Run the official static linter with `cargo clippy -- -D warnings`.
// Leaving `let temporary = 5;` unread or writing `flag == true` emits
// `unused_variables` and `clippy::bool_comparison` diagnostics.
fn is_ready(flag: bool) -> bool {
    flag
}

#[kani::proof]
fn verify_is_ready() {
    assert!(is_ready(true));
    assert!(!is_ready(false));
}
