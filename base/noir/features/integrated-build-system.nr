// Nargo.toml defines the binary target directly inside the toolchain:
// [package]
// name = "greet-cli"
// type = "bin"
//
// Build natively: nargo compile
fn main() {
    println("Hello from greet-cli!");
}
