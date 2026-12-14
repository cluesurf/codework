fn main() {
    let numbers = array![1_u32, 2, 3];
    let mut total = 0;
    for value in numbers.span() {
        let doubled = *value * 2;
        total += doubled;
    };
    assert_eq!(total, 12);
}
