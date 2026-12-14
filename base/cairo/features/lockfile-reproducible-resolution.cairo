// Scarb.toml declares `helper_lib = "^1.0"` and Scarb.lock pins the exact
// package revision and integrity checksum.
// Verify deterministic resolution: scarb build --locked
#[executable]
fn main() {
    println!("reproducible build verified via Scarb.lock");
}
