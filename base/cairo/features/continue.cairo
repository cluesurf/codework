fn sum_positive(items: Span<i32>) -> i32 {
    let mut total: i32 = 0;
    for item in items {
        if *item < 0 {
            continue;
        }
        total += *item;
    };
    total
}

fn main() {
    assert_eq!(sum_positive(array![3, -1, 4, -2, 5].span()), 12);
    assert_eq!(sum_positive(array![-5, -1].span()), 0);
}
