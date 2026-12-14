use vstd::prelude::*;

verus! {

pub fn add_one(value: i64) -> (result: i64)
    requires
        value < 1_000_000,
    ensures
        result == value + 1,
{
    value + 1
}

pub fn square(value: i64) -> (result: i64)
    requires
        -1_000_000 <= value <= 1_000_000,
    ensures
        result == value * value,
{
    value * value
}

} // verus!

pub fn apply_all(steps: &[fn(i64) -> i64], initial: i64) -> i64 {
    steps.iter().fold(initial, |acc, step| step(acc))
}

fn main() {
    let pipeline: [fn(i64) -> i64; 2] = [add_one, square];
    assert_eq!(apply_all(&pipeline, 3), 16);
}
