use vstd::prelude::*;

verus! {

pub fn sum_slice(values: &[i64]) -> (total: i64)
    requires
        values@.len() <= 1_000,
        forall|k: int| 0 <= k < values@.len() ==> -1_000_000 <= values@[k] <= 1_000_000,
    ensures
        -1_000_000 * values@.len() <= total <= 1_000_000 * values@.len(),
{
    let mut total: i64 = 0;
    let mut index: usize = 0;
    while index < values.len()
        invariant
            0 <= index <= values.len(),
            values@.len() <= 1_000,
            forall|k: int| 0 <= k < values@.len() ==> -1_000_000 <= values@[k] <= 1_000_000,
            -1_000_000 * index <= total <= 1_000_000 * index,
        decreases values.len() - index,
    {
        total = total + values[index];
        index = index + 1;
    }
    total
}

pub fn borrow_then_mutate() -> (result: (i64, usize))
    ensures
        result.1 == 4,
{
    let mut data: Vec<i64> = Vec::new();
    data.push(2);
    data.push(4);
    data.push(6);
    let total = sum_slice(data.as_slice());
    // Immutable borrow ends above, so mutating `data` requires no GC.
    data.push(8);
    (total, data.len())
}

} // verus!

fn main() {
    assert_eq!(borrow_then_mutate(), (12, 4));
}
