fn first_even(numbers: &[i32]) -> i32 {
    for &number in numbers {
        if number % 2 == 0 {
            return number;
        }
    }
    -1
}

#[kani::proof]
#[kani::unwind(6)]
fn verify_early_return() {
    assert_eq!(first_even(&[1, 3, 8, 10]), 8);
    assert_eq!(first_even(&[1, 3, 5]), -1);
}
