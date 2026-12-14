// Compile to portable Sierra and Cairo Assembly (CASM) bytecode:
// scarb build   -> emits target/dev/hello.sierra.json
// Execute on the Cairo VM:
// scarb execute -> prints "Hello, Ada!"
#[executable]
fn main() {
    println!("Hello, Ada!");
}
