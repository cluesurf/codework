use vstd::prelude::*;

verus! {

pub fn add_with_closure(step: i32, input: i32) -> (result: i32)
    requires
        -1000 <= step <= 1000,
        -1000 <= input <= 1000,
    ensures
        result == input + step,
{
    let adder = |value: i32| -> (sum: i32)
        requires
            -1000 <= value <= 1000,
        ensures
            sum == value + step,
    {
        value + step
    };
    adder(input)
}

} // verus!

pub fn make_adder(step: i32) -> impl Fn(i32) -> i32 {
    move |value| value + step
}

fn main() {
    let add_five = make_adder(5);
    assert_eq!(add_five(7), 12);
    assert_eq!(make_adder(10)(3), 13);
}
