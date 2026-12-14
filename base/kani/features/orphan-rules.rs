use std::fmt;

struct LocalInt(i32);

impl fmt::Display for LocalInt {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(formatter, "LocalInt({})", self.0)
    }
}

// `impl fmt::Display for Vec<i32>` is rejected by the orphan rule (E0117).
#[kani::proof]
fn verify_orphan_rules() {
    assert_eq!(format!("{}", LocalInt(7)), "LocalInt(7)");
}
