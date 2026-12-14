// Cargo.toml:
// [package]
// name = "pinned-app"
// version = "0.1.0"
// edition = "2024"
//
// [dependencies]
// helper-lib = "^1.0"
// vstd = "0.0.0-2026-01-01"
//
// Resolve once into Cargo.lock, then rebuild reproducibly with checksum verification:
// cargo build --locked
use vstd::prelude::*;

verus! {

pub fn pinned_major() -> (major: u32)
    ensures
        major == 1,
{
    1
}

} // verus!

fn main() {
    assert_eq!(pinned_major(), 1);
}
