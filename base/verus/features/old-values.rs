use vstd::prelude::*;

verus! {

pub struct Counter {
    pub value: u64,
}

pub fn bump(counter: &mut Counter, delta: u64)
    requires
        old(counter).value + delta <= u64::MAX,
    ensures
        counter.value == old(counter).value + delta,
{
    counter.value = counter.value + delta;
}

} // verus!

fn main() {
    let mut counter = Counter { value: 10 };
    bump(&mut counter, 3);
    assert_eq!(counter.value, 13);
}
