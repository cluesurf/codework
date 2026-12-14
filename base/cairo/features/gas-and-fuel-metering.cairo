// Sierra automatically inserts deterministic gas withdrawals into every loop.
fn spin(iterations: u32) -> u32 {
    let mut count: u32 = 0;
    while count < iterations {
        count += 1;
    };
    count
}

#[test]
#[available_gas(50000)]
fn test_spin_within_budget() {
    assert_eq!(spin(5), 5);
}

#[test]
#[available_gas(500)]
#[should_panic(expected: ('Out of gas',))]
fn test_spin_out_of_gas() {
    let _ = spin(100_000);
}
