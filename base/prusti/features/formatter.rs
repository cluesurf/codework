// Format deterministically with the official formatter:
// cargo fmt (or rustfmt src/main.rs)
fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

fn main() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
