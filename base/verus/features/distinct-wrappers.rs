use vstd::prelude::*;

verus! {

#[derive(Clone, Copy)]
pub struct CelsiusInt(pub i32);

#[derive(Clone, Copy)]
pub struct FahrenheitInt(pub i32);

pub fn is_boiling_int(temp: CelsiusInt) -> (boiling: bool)
    ensures
        boiling == (temp.0 >= 100),
{
    temp.0 >= 100
}

} // verus!

pub struct Celsius(pub f64);
pub struct Fahrenheit(pub f64);

pub fn is_boiling(temp: Celsius) -> bool {
    temp.0 >= 100.0
}

fn main() {
    assert!(is_boiling(Celsius(100.0)));
    assert!(is_boiling_int(CelsiusInt(100)));
    // Passing `Fahrenheit(100.0)` or raw `100.0` to `is_boiling` fails type checking.
}
