use vstd::prelude::*;

verus! {

pub fn classify_score(score: i32) -> (status: &'static str)
    ensures
        score >= 50 ==> status == "high",
        score < 50 ==> status == "low",
{
    let status: &'static str;
    if score >= 50 {
        status = "high";
    } else {
        // Omitting this branch fails compilation (E0381: possibly uninitialized).
        status = "low";
    }
    status
}

} // verus!

fn main() {
    assert_eq!(classify_score(72), "high");
    assert_eq!(classify_score(30), "low");
}
