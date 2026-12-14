use vstd::prelude::*;

verus! {

pub fn inspect_magic() -> (result: (usize, u8, u8, u8, u8))
    ensures
        result == (4usize, 80u8, 78u8, 71u8, 10u8),
{
    let magic: &[u8; 4] = b"PNG\x0A";
    (magic.len(), magic[0], magic[1], magic[2], magic[3])
}

} // verus!

fn main() {
    let (len, b0, b1, b2, b3) = inspect_magic();
    assert_eq!(len, 4);
    assert_eq!([b0, b1, b2, b3], [80, 78, 71, 10]);
}
