use vstd::prelude::*;

verus! {

pub fn sum_even_range() -> (total: u32)
    ensures
        total == 30,
{
    let mut total: u32 = 0;
    let mut value: u32 = 2;
    while value <= 10
        invariant
            value % 2 == 0,
            2 <= value <= 12,
            total == if value == 2 { 0 } else if value == 4 { 2 } else if value == 6 { 6 }
                else if value == 8 { 12 } else if value == 10 { 20 } else { 30 },
        decreases 12 - value,
    {
        total = total + value;
        value = value + 2;
    }
    total
}

} // verus!

fn main() {
    let iter_sum: u32 = (2..=10).step_by(2).sum();
    assert_eq!(iter_sum, 30);
    assert_eq!(sum_even_range(), 30);
}
