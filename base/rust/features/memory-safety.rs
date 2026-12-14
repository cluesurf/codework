fn sum_slice(nums: &[i32]) -> i32 {
    nums.iter().sum()
}

fn main() {
    let mut values = vec![2, 4, 6];
    let total = sum_slice(&values);
    values.push(8);
    println!("sum={total} len={}", values.len());
}
