use vstd::prelude::*;

verus! {

pub fn sum_doubled() -> (total: i32)
    ensures
        total == 12,
{
    let numbers = [1, 2, 3];
    let mut total = 0;
    let mut index = 0;
    while index < numbers.len()
        invariant
            0 <= index <= numbers.len(),
            total == if index == 0 { 0 } else if index == 1 { 2 } else if index == 2 { 6 } else { 12 },
        decreases numbers.len() - index,
    {
        let doubled = numbers[index] * 2;
        total = total + doubled;
        index = index + 1;
    }
    total
}

} // verus!

fn main() {
    assert_eq!(sum_doubled(), 12);
}
