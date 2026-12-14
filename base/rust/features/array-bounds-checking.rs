fn read_at(nums: &[i32; 3], index: usize) -> i32 {
    nums[index]
}

fn main() {
    let nums = [10, 20, 30];
    println!("{}", read_at(&nums, 2));
    // read_at(&nums, 5) panics at runtime with an index-out-of-bounds error.
}
