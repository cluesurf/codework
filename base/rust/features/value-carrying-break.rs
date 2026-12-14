fn first_doubled_over_ten(nums: &[i32]) -> i32 {
    let mut i = 0;
    loop {
        if i >= nums.len() {
            break 0;
        }
        if nums[i] > 10 {
            break nums[i] * 2;
        }
        i += 1;
    }
}

fn main() {
    println!("{} {}", first_doubled_over_ten(&[3, 7, 12, 19]), first_doubled_over_ten(&[1, 2, 11]));
}
