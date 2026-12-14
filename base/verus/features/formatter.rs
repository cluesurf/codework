// Official Verus formatter: `verusfmt src/main.rs` (alongside `rustfmt` for Rust items)
// Deterministically formats both `verus!` specification clauses and Rust code.
use vstd::prelude::*;

verus! {

pub fn greeting_prefix() -> (prefix: &'static str)
    ensures
        prefix == "Hello",
{
    "Hello"
}

} // verus!

pub fn greet(name: &str) -> String {
    format!("{}, {name}!", greeting_prefix())
}

fn main() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
