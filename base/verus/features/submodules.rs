use vstd::prelude::*;

pub mod math {
    use vstd::prelude::*;

    verus! {

    pub fn square(x: i64) -> (result: i64)
        requires
            -1_000_000 <= x <= 1_000_000,
        ensures
            result == x * x,
    {
        x * x
    }

    } // verus!

    pub mod test {
        use super::square;

        pub fn verify_square() {
            assert_eq!(square(5), 25);
            assert_eq!(square(-4), 16);
        }
    }
}

fn main() {
    assert_eq!(math::square(5), 25);
    math::test::verify_square();
}
