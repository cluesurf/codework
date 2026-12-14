// Format Rust sources and Kani harnesses deterministically with `rustfmt` or `cargo fmt`.
fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

#[kani::proof]
fn verify_formatted_greet() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
