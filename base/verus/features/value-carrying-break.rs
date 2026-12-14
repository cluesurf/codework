use vstd::prelude::*;

verus! {

pub fn first_doubled_over_ten(nums: &[i32]) -> (result: i32)
    requires
        forall|k: int| 0 <= k < nums@.len() ==> i32::MIN / 2 <= nums@[k] <= i32::MAX / 2,
    ensures
        result == -1 || result > 20,
{
    let mut index: usize = 0;
    let found: i32 = loop
        invariant
            0 <= index <= nums.len(),
        decreases nums.len() - index,
    {
        if index >= nums.len() {
            break -1;
        }
        let n = nums[index];
        if n > 10 {
            break n * 2;
        }
        index = index + 1;
    };
    found
}

} // verus!

fn main() {
    assert_eq!(first_doubled_over_ten(&[3, 7, 12, 19]), 24);
    assert_eq!(first_doubled_over_ten(&[1, 2, 11]), 22);
}
