use vstd::prelude::*;

verus! {

pub fn shadow_steps(parsed: i32) -> (final_value: i32)
    requires
        parsed == 42,
    ensures
        final_value == 84,
{
    let value: &str = "42";
    let _raw_len = value.len();
    let value: i32 = parsed;
    let value: i32 = value * 2;
    value
}

} // verus!

fn main() {
    let raw = "42";
    let parsed: i32 = raw.parse().unwrap();
    assert_eq!(shadow_steps(parsed), 84);
}
