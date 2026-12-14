use prusti_contracts::*;

#[requires(index < 3)]
#[ensures(result == nums[index])]
fn read_at(nums: &[i32; 3], index: usize) -> i32 {
    // Prusti proves `index < 3` statically; out-of-bounds index 5 traps at runtime.
    nums[index]
}

fn main() {
    let nums = [10, 20, 30];
    assert_eq!(read_at(&nums, 2), 30);
}
