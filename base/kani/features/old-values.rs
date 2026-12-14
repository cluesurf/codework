// Verify with: kani -Z function-contracts old-values.rs
#[derive(Clone, Copy)]
struct Counter {
    value: i32,
}

#[kani::requires(counter.value.checked_add(delta).is_some())]
#[kani::modifies(counter)]
#[kani::ensures(|_| counter.value == old(counter.value) + delta)]
fn bump(counter: &mut Counter, delta: i32) {
    counter.value += delta;
}

#[kani::proof_for_contract(bump)]
fn verify_bump_contract() {
    let mut counter = Counter { value: kani::any() };
    let delta: i32 = kani::any();
    bump(&mut counter, delta);
}

#[kani::proof]
fn verify_bump_concrete() {
    let mut counter = Counter { value: 10 };
    bump(&mut counter, 3);
    assert_eq!(counter.value, 13);
}
