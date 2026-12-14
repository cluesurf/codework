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
// Verify and emit binary: cargo verus build --bin greet-cli
use vstd::prelude::*;

verus! {

pub fn banner() -> (text: &'static str)
    ensures
        text == "greet-cli ready",
{
    "greet-cli ready"
}

} // verus!

fn main() {
    println!("{}", banner());
}
