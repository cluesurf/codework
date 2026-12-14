// Emit bit-for-bit identical binaries across directories:
// rustc -O --remap-path-prefix="$PWD"=/src -C symbol-mangling-version=v0 reproducible-deterministic-binaries.rs -o hello
fn main() {
    println!("Hello, Ada!");
}
