fn first_even(numbers: Span<i32>) -> i32 {
    for number in numbers {
        if *number % 2 == 0 {
            return *number;
        }
    };
    -1
}

fn main() {
    assert_eq!(first_even(array![1, 3, 8, 10].span()), 8);
    assert_eq!(first_even(array![1, 3, 5].span()), -1);
}
