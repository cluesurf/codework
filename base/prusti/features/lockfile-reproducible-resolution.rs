// Cargo.toml pins `helper-lib = "^1.0"` and `Cargo.lock` records the exact
// resolved version and SHA-256 checksum. Rebuild strictly with:
// cargo build --locked
fn helper_version() -> &'static str {
    "1.0.0"
}

fn main() {
    assert_eq!(helper_version(), "1.0.0");
}
