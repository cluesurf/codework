// Build a single static executable with zero dynamic library dependencies:
// rustc --target x86_64-unknown-linux-musl -C target-feature=+crt-static -O single-static-binary-distribution.rs -o hello
fn main() {
    println!("Hello, Ada!");
}
