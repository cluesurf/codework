// rust-analyzer and Prusti Assistant expose hover signature
// `pub fn greet(name: &str) -> String`, go-to-definition, and inline
// contract verification diagnostics over LSP.
pub fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

fn main() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
