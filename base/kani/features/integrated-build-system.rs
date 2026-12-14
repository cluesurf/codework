// Cargo.toml:
// [package]
// name = "greet-cli"
// version = "0.1.0"
// edition = "2024"
//
// Build executable target with `cargo build` and verify with `cargo kani`.
fn greeting() -> &'static str {
    "greet-cli ready"
}

#[kani::proof]
fn verify_greeting() {
    assert_eq!(greeting(), "greet-cli ready");
}

fn main() {
    println!("{}", greeting());
}
