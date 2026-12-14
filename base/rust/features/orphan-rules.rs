use std::fmt;

struct LocalInt(i32);

impl fmt::Display for LocalInt {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "LocalInt({})", self.0)
    }
}
// `impl fmt::Display for Vec<i32>` is rejected by the orphan rule (E0117).

fn main() {
    println!("{}", LocalInt(7));
}
