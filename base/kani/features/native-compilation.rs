// Verify with `kani native-compilation.rs` and compile natively with:
// rustc -O native-compilation.rs -o hello
fn message() -> &'static str {
    "Hello, Ada!"
}

#[kani::proof]
fn verify_message() {
    assert_eq!(message(), "Hello, Ada!");
}

fn main() {
    println!("{}", message());
}
