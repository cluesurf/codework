fn main() {
    let valid_sum = 200_u8.checked_add(50);
    let overflowed_sum = 250_u8.checked_add(10);
    assert_eq!(valid_sum, Some(250));
    assert_eq!(overflowed_sum, None);
    println!("{valid_sum:?} {overflowed_sum:?}");
}
