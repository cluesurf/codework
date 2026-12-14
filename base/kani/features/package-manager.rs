// Cargo.toml:
// [package]
// name = "hello-demo"
// version = "0.1.0"
// edition = "2024"
//
// Build with `cargo build` and verify harnesses with `cargo kani`.
#[kani::proof]
fn verify_package_entry() {
    let name = "hello-demo";
    assert_eq!(name.len(), 10);
}

fn main() {
    println!("hello-demo");
}
