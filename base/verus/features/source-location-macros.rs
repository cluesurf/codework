use vstd::prelude::*;

verus! {

pub open spec fn is_positive_line(line_number: u32) -> bool {
    line_number > 0
}

} // verus!

pub fn log_here() -> String {
    format!("{}:{}", file!(), line!())
}

fn main() {
    let location = log_here();
    assert!(location.contains(':'));
}
