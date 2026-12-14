// Constrained newtypes enforce non-power-of-two bit widths in Noir.
struct U5 { value: u8 }
struct I12 { value: i16 }

impl U5 {
    fn new(value: u8) -> Self {
        assert(value < 32, "u5 overflow");
        Self { value }
    }
    fn add(self, other: Self) -> Self { Self::new(self.value + other.value) }
}

impl I12 {
    fn new(value: i16) -> Self {
        assert((value >= -2048) & (value <= 2047), "i12 overflow");
        Self { value }
    }
    fn add(self, other: Self) -> Self { Self::new(self.value + other.value) }
}

#[test]
fn test_arbitrary_bit_width_integers() {
    assert_eq(U5::new(12).add(U5::new(7)).value, 19);
    assert_eq(I12::new(1000).add(I12::new(1000)).value, 2000);
}

#[test(should_fail_with = "u5 overflow")]
fn test_u5_overflow() { let _ = U5::new(31).add(U5::new(1)); }
