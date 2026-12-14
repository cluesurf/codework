use std::fmt;
use vstd::prelude::*;

verus! {

pub struct LocalInt(pub i32);

impl LocalInt {
    pub fn get(&self) -> (value: i32)
        ensures
            value == self.0,
    {
        self.0
    }
}

} // verus!

impl fmt::Display for LocalInt {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(formatter, "LocalInt({})", self.get())
    }
}

// Implementing external `fmt::Display` directly for external `Vec<i32>` fails with E0117.
fn main() {
    assert_eq!(format!("{}", LocalInt(7)), "LocalInt(7)");
}
