use vstd::prelude::*;

verus! {

pub fn squared_norm(width: i64, height: i64) -> (result: i64)
    requires
        -10_000 <= width <= 10_000,
        -10_000 <= height <= 10_000,
    ensures
        result == width * width + height * height,
{
    fn square_int(value: i64) -> (sq: i64)
        requires
            -10_000 <= value <= 10_000,
        ensures
            sq == value * value,
    {
        value * value
    }
    square_int(width) + square_int(height)
}

} // verus!

pub fn hypotenuse(width: f64, height: f64) -> f64 {
    fn square(value: f64) -> f64 {
        value * value
    }
    (square(width) + square(height)).sqrt()
}

fn main() {
    assert_eq!(hypotenuse(3.0, 4.0), 5.0);
    assert_eq!(hypotenuse(5.0, 12.0), 13.0);
}
