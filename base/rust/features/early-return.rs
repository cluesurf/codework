fn first_even(numbers: &[i32]) -> i32 {
    for &value in numbers {
        if value % 2 == 0 {
            return value;
        }
    }
    -1
}

fn main() {
    assert_eq!(first_even(&[1, 3, 8, 10]), 8);
    assert_eq!(first_even(&[1, 3, 5]), -1);
    println!("{} {}", first_even(&[1, 3, 8, 10]), first_even(&[1, 3, 5]));
}
