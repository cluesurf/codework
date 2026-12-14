use vstd::prelude::*;

verus! {

pub fn read_at(nums: &[i32; 3], index: usize) -> (value: i32)
    requires
        index < nums.len(),
    ensures
        value == nums@[index as int],
{
    nums[index]
}

} // verus!

fn main() {
    let nums = [10, 20, 30];
    assert_eq!(read_at(&nums, 2), 30);
    // Out-of-bounds indexing `nums[5]` is rejected statically by Verus and traps at runtime.
    assert_eq!(nums.get(5), None);
}
