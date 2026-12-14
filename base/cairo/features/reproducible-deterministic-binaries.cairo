// Cairo compiles deterministically without embedding timestamps or build paths:
// scarb build emits bit-for-bit identical target/dev/hello.sierra.json artifacts
// with matching SHA-256 digests and Starknet class hashes across build directories.
#[executable]
fn main() {
    println!("Hello, Ada!");
}
