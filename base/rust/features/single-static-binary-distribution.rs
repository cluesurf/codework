// Build a fully static executable with zero dynamic library dependencies:
// cargo build --release --target x86_64-unknown-linux-musl
// ldd target/x86_64-unknown-linux-musl/release/hello -> not a dynamic executable
fn main() {
    println!("Hello, Ada!");
}
