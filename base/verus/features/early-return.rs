use vstd::prelude::*;

verus! {

pub fn first_even(nums: &[i32]) -> (result: i32)
    ensures
        result != -1 ==> exists|k: int| 0 <= k < nums@.len() && nums@[k] == result && result % 2 == 0,
        result == -1 ==> forall|k: int| 0 <= k < nums@.len() ==> nums@[k] % 2 != 0,
{
    let mut index: usize = 0;
    while index < nums.len()
        invariant
            0 <= index <= nums.len(),
            forall|k: int| 0 <= k < index ==> nums@[k] % 2 != 0,
        decreases nums.len() - index,
    {
        if nums[index] % 2 == 0 {
            return nums[index];
        }
        index = index + 1;
    }
    -1
}

} // verus!

fn main() {
    assert_eq!(first_even(&[1, 3, 8, 10]), 8);
    assert_eq!(first_even(&[1, 3, 5]), -1);
}
