use vstd::prelude::*;

verus! {

pub fn verify_radices() -> (all_equal: bool)
    ensures
        all_equal,
{
    let binary: u32 = 0b101010;
    let octal: u32 = 0o52;
    let hex: u32 = 0x2A;
    assert(binary == 42 && octal == 42 && hex == 42);
    binary == octal && octal == hex
}

} // verus!

fn main() {
    assert!(verify_radices());
}
