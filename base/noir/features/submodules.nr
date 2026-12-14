mod math {
    pub fn square(x: i32) -> i32 {
        x * x
    }

    mod test {
        use super::square;

        #[test]
        fn test_square() {
            assert_eq(square(5), 25);
        }
    }
}

#[test]
fn test_math_export() {
    assert_eq(math::square(5), 25);
}
