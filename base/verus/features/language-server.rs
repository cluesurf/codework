// Official Verus LSP: `verus-analyzer` (built on `rust-analyzer`)
// Provides hover type/spec info and go-to-definition for `greet` and `verus!` proofs.
use vstd::prelude::*;

verus! {

pub fn default_target() -> (name: &'static str)
    ensures
        name == "Ada",
{
    "Ada"
}

} // verus!

pub fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

fn main() {
    assert_eq!(greet(default_target()), "Hello, Ada!");
}
