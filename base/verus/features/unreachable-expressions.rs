use vstd::prelude::*;

verus! {

pub fn parity_label(n: i64) -> (label: &'static str)
    requires
        n > i64::MIN,
    ensures
        (n % 2 == 0) ==> label == "even",
        (n % 2 != 0) ==> label == "odd",
{
    let magnitude = if n < 0 { -n } else { n };
    match magnitude % 2 {
        0 => "even",
        1 => "odd",
        _ => unreached(),
    }
}

} // verus!

fn main() {
    assert_eq!(parity_label(4), "even");
    assert_eq!(parity_label(7), "odd");
}
