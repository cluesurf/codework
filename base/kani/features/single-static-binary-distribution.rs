// Verify with `cargo kani`, then build a static executable with zero shared libraries:
// cargo build --release --target x86_64-unknown-linux-musl
// ldd target/x86_64-unknown-linux-musl/release/hello -> not a dynamic executable
fn greeting() -> &'static str {
    "Hello, Ada!"
}

#[kani::proof]
fn verify_static_greeting() {
    assert_eq!(greeting(), "Hello, Ada!");
}

fn main() {
    println!("{}", greeting());
}
