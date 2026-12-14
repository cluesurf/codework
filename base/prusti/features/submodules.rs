mod math {
    pub fn square(value: i32) -> i32 {
        value * value
    }

    #[cfg(test)]
    pub mod test {
        use super::square;

        #[test]
        fn checks_square() {
            assert_eq!(square(5), 25);
        }
    }
}

fn main() {
    assert_eq!(math::square(5), 25);
}
