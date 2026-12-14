use vstd::prelude::*;

verus! {

pub open spec fn spec_sum_positive(items: Seq<i32>) -> int
    decreases items.len(),
{
    if items.len() == 0 {
        0
    } else {
        let last = items.last();
        spec_sum_positive(items.drop_last()) + if last > 0 { last as int } else { 0 }
    }
}

pub fn sum_positive(items: &[i32]) -> (total: i64)
    requires
        items@.len() <= 1_000,
        forall|k: int| 0 <= k < items@.len() ==> -1_000_000 <= items@[k] <= 1_000_000,
    ensures
        total as int == spec_sum_positive(items@),
{
    let mut total: i64 = 0;
    let mut index: usize = 0;
    while index < items.len()
        invariant
            0 <= index <= items.len(),
            total as int == spec_sum_positive(items@.subrange(0, index as int)),
            0 <= total <= (index as i64) * 1_000_000,
        decreases items.len() - index,
    {
        let value = items[index];
        index = index + 1;
        if value <= 0 {
            continue;
        }
        total = total + value as i64;
    }
    total
}

} // verus!

fn main() {
    assert_eq!(sum_positive(&[3, -1, 4, -2, 5]), 12);
    assert_eq!(sum_positive(&[-5, -1]), 0);
}
