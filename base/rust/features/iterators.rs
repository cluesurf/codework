fn odd_square_sum(nums: &[i32]) -> i32 {
    nums.iter().copied().filter(|n| n % 2 != 0).map(|n| n * n).sum()
}

fn main() {
    println!("{}", odd_square_sum(&[1, 2, 3, 4, 5]));
}
