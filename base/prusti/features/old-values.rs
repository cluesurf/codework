use prusti_contracts::*;

struct Counter {
    value: i32,
}

#[requires(delta >= 0 && counter.value <= i32::MAX - delta)]
#[ensures(counter.value == old(counter.value) + delta)]
fn bump(counter: &mut Counter, delta: i32) {
    counter.value += delta;
}

fn main() {
    let mut counter = Counter { value: 10 };
    bump(&mut counter, 3);
    assert_eq!(counter.value, 13);
}
