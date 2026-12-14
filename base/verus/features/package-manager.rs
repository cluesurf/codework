// Cargo.toml:
// [package]
// name = "hello-demo"
// version = "0.1.0"
// edition = "2024"
//
// [dependencies]
// vstd = "0.0.0-2026-01-01"
//
// Verify and build with Cargo + Verus: cargo verus build
use vstd::prelude::*;

verus! {

pub fn demo_code() -> (code: u32)
    ensures
        code == 200,
{
    200
}

} // verus!

fn main() {
    println!("hello-demo: {}", demo_code());
}
