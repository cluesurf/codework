use core::fmt::{Display, Error, Formatter};

#[derive(Copy, Drop)]
struct LocalInt {
    value: i32,
}

impl LocalIntDisplay of Display<LocalInt> {
    fn fmt(self: @LocalInt, ref f: Formatter) -> Result<(), Error> {
        write!(f, "LocalInt({})", *self.value)
    }
}

// Implementing an external trait like `Display` directly for an external type
// such as `Array<i32>` violates trait coherence; wrap it in a local type instead.
fn main() {
    let wrapped = LocalInt { value: 7 };
    assert_eq!(format!("{wrapped}"), "LocalInt(7)");
}
