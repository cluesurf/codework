use vstd::prelude::*;

verus! {

pub fn halvings(mut n: u32) -> (steps: u32)
    ensures
        n == 1 ==> steps == 0,
{
    let original = n;
    let mut steps: u32 = 0;
    while n > 1
        invariant
            steps + n <= original,
        decreases n,
    {
        n = n / 2;
        steps = steps + 1;
    }
    steps
}

} // verus!

fn main() {
    assert_eq!(halvings(16), 4);
    assert_eq!(halvings(1), 0);
}
