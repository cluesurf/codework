use std::fmt;

struct LocalInt(i32);

impl fmt::Display for LocalInt {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(formatter, "LocalInt({})", self.0)
    }
}

// Implementing `fmt::Display` directly for `Vec<i32>` is rejected by the orphan rule (E0117).
fn main() {
    assert_eq!(LocalInt(7).to_string(), "LocalInt(7)");
}
