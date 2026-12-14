fn halvings(mut number: u32) -> u32 {
    let mut steps = 0;
    while number > 1 {
        number /= 2;
        steps += 1;
    }
    steps
}

#[kani::proof]
#[kani::unwind(7)]
fn verify_pretest_loops() {
    assert_eq!(halvings(16), 4);
    assert_eq!(halvings(1), 0);
    assert_eq!(halvings(0), 0);
}
