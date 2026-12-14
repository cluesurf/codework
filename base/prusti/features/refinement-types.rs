use prusti_contracts::*;

#[invariant(self.0 != 0)]
pub struct NonZero(i32);

impl NonZero {
    #[ensures(match result { Some(ref v) => v.0 == value && value != 0, None => value == 0 })]
    pub fn new(value: i32) -> Option<Self> {
        if value != 0 { Some(Self(value)) } else { None }
    }

    #[pure]
    #[ensures(result != 0)]
    pub fn get(&self) -> i32 {
        self.0
    }
}

#[requires(!(numerator == i32::MIN && divisor.get() == -1))]
pub fn divide(numerator: i32, divisor: NonZero) -> i32 {
    numerator / divisor.get()
}

fn main() {
    let divisor = NonZero::new(4).unwrap();
    assert_eq!(divide(20, divisor), 5);
    assert!(NonZero::new(0).is_none());
}
