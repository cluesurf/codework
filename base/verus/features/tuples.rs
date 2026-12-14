use vstd::prelude::*;

verus! {

pub fn author_pair() -> (pair: (&'static str, u16))
    ensures
        pair.0 == "Ada",
        pair.1 == 1843,
{
    ("Ada", 1843)
}

} // verus!

fn main() {
    let pair = author_pair();
    assert_eq!(pair.0, "Ada");
    assert_eq!(pair.1, 1843);
}
