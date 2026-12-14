mod math {
    pub fn square(value: i32) -> i32 {
        value * value
    }

    // Nested verification submodule shares the file without running on ordinary calls.
    pub mod test {
        use super::square;

        #[kani::proof]
        pub fn verify_square() {
            assert_eq!(square(5), 25);
            let input: i16 = kani::any();
            kani::assume((-100..=100).contains(&input));
            assert!(square(input as i32) >= 0);
        }
    }
}

fn main() {
    assert_eq!(math::square(5), 25);
}
