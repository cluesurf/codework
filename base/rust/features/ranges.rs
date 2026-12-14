fn sum_even_range(start: i32, end: i32, step: usize) -> i32 {
    (start..=end).step_by(step).sum()
}

fn main() {
    println!("{}", sum_even_range(2, 10, 2));
}
