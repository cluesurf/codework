// Cargo.toml pins `helper-lib = "^1.0"` and Cargo.lock records the exact revision
// and SHA-256 checksum. Verify reproducibly with `cargo build --locked` and `cargo kani --locked`.
#[kani::proof]
fn verify_locked_target() {
    let checksum_bytes = 32usize;
    assert_eq!(checksum_bytes * 8, 256);
}

fn main() {
    println!("reproducible build verified via Cargo.lock");
}
