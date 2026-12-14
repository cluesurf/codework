use vstd::prelude::*;

verus! {

pub fn code_point(ch: char) -> (code: u32)
    ensures
        code == ch as u32,
{
    ch as u32
}

pub fn inspect_chars() -> (codes: (u32, u32))
    ensures
        codes == (65u32, 937u32),
{
    let letter: char = 'A';
    let omega: char = 'Ω';
    (code_point(letter), code_point(omega))
}

} // verus!

fn main() {
    assert_eq!(inspect_chars(), (65, 937));
}
