// Verify with Verus, then link a single zero-shared-library static binary:
// rustc -O --target x86_64-unknown-linux-musl -C target-feature=+crt-static hello.rs -o hello
use vstd::prelude::*;

verus! {

pub fn message() -> (text: &'static str)
    ensures
        text == "Hello, Ada!",
{
    "Hello, Ada!"
}

} // verus!

fn main() {
    println!("{}", message());
}
