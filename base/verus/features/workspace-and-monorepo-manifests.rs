// Workspace Cargo.toml:
// [workspace]
// resolver = "2"
// members = ["math-lib", "app-bin"]
//
// Build and verify all workspace members under one Cargo.lock:
// cargo verus build --workspace
use vstd::prelude::*;

pub mod math_lib {
    use vstd::prelude::*;

    verus! {

    pub fn add(a: i32, b: i32) -> (sum: i32)
        requires
            -1_000_000 <= a <= 1_000_000,
            -1_000_000 <= b <= 1_000_000,
        ensures
            sum == a + b,
    {
        a + b
    }

    } // verus!
}

fn main() {
    assert_eq!(math_lib::add(2, 3), 5);
}
