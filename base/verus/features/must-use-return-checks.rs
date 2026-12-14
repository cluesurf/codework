#![deny(unused_must_use)]

use vstd::prelude::*;

verus! {

#[must_use = "inspect save_record result before continuing"]
pub fn save_record(id: u64) -> (result: Result<bool, &'static str>)
    ensures
        id > 0 ==> result == Ok::<bool, &'static str>(true),
        id == 0 ==> result == Err::<bool, &'static str>("invalid id"),
{
    if id == 0 {
        Err("invalid id")
    } else {
        Ok(true)
    }
}

} // verus!

fn main() {
    // Calling `save_record(1);` without inspecting it fails under `unused_must_use`.
    let status = save_record(1);
    assert_eq!(status, Ok(true));
}
