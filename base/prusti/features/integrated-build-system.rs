// Cargo.toml:
// [package]
// name = "greet-cli"
// version = "0.1.0"
// edition = "2024"
//
// [[bin]]
// name = "greet-cli"
// path = "src/main.rs"
//
// Build and verify natively: cargo prusti && cargo build --release
fn main() {
    println!("greet-cli ready");
}
