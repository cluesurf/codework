// rust-analyzer provides hover signature `pub fn greet(name: &str) -> String`
// and go-to-definition across Rust sources and Kani proof harnesses over LSP.
pub fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

#[kani::proof]
fn verify_greet() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
