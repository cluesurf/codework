use vstd::prelude::*;

verus! {

pub fn sum_up_to(n: u64) -> (total: u64)
    requires
        n <= 10_000,
    ensures
        total as int == n * (n - 1) / 2,
{
    let mut i: u64 = 0;
    let mut total: u64 = 0;
    while i < n
        invariant
            0 <= i <= n,
            n <= 10_000,
            total as int == i * (i - 1) / 2,
        decreases n - i,
    {
        total = total + i;
        i = i + 1;
    }
    total
}

} // verus!

fn main() {
    assert_eq!(sum_up_to(5), 10);
    assert_eq!(sum_up_to(0), 0);
}
