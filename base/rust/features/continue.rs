fn sum_positive(items: &[i32]) -> i32 {
    let mut total = 0;
    for &item in items {
        if item < 0 {
            continue;
        }
        total += item;
    }
    total
}

fn main() {
    assert_eq!(sum_positive(&[3, -1, 4, -2, 5]), 12);
    assert_eq!(sum_positive(&[-5, -1]), 0);
    println!("{} {}", sum_positive(&[3, -1, 4, -2, 5]), sum_positive(&[-5, -1]));
}
