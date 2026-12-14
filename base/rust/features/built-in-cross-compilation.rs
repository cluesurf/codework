// Cross-compile from one host toolchain:
// rustup target add x86_64-unknown-linux-musl aarch64-apple-darwin
// cargo build --release --target x86_64-unknown-linux-musl
// cargo build --release --target aarch64-apple-darwin
fn main() {
    println!("Hello, Ada!");
}
