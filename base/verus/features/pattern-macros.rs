use vstd::prelude::*;

macro_rules! unless {
    ($condition:expr, $body:expr) => {
        if !($condition) {
            $body;
        }
    };
}

verus! {

pub fn apply_unless() -> (total: i32)
    ensures
        total == 99,
{
    let mut total: i32 = 0;
    unless!(false, total = 99);
    unless!(true, total = 0);
    total
}

} // verus!

fn main() {
    assert_eq!(apply_unless(), 99);
}
