// Scarb.toml declares the native executable target `greet-cli`:
// [[target.executable]]
// name = "greet-cli"
// function = "greet_cli::main"
//
// Build natively: scarb build --target-name greet-cli
#[executable]
fn main() {
    println!("Hello from greet-cli!");
}
