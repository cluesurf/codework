// Verify and compile directly to a standalone native binary:
// verus --compile native-compilation.rs
use vstd::prelude::*;

verus! {

pub fn recipient() -> (name: &'static str)
    ensures
        name == "Ada",
{
    "Ada"
}

} // verus!

fn main() {
    println!("Hello, {}!", recipient());
}
