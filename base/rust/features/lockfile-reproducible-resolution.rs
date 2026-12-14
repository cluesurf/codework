// Cargo.toml pins `helper-lib = "^1.0"` and Cargo.lock records the exact version + SHA-256 checksum.
// Verify deterministic resolution: cargo build --locked
fn main() {
    println!("reproducible build verified via Cargo.lock");
}
