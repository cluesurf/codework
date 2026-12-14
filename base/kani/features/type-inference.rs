#[kani::proof]
#[kani::unwind(5)]
fn verify_type_inference() {
    let values = [1, 2, 3];
    let doubled = values.map(|item| item * 2);
    let mut sum = 0;
    for item in doubled {
        sum += item;
    }
    assert_eq!(doubled, [2, 4, 6]);
    assert_eq!(sum, 12);
}
