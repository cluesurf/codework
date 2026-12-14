use vstd::prelude::*;

verus! {

pub fn classify_score(score: u32) -> (tier: &'static str)
    ensures
        score == 100 ==> tier == "perfect",
        80 <= score <= 99 ==> tier == "strong",
        60 <= score <= 79 ==> tier == "passing",
        (score < 60 || score > 100) ==> tier == "retry",
{
    match score {
        100 => "perfect",
        80..=99 => "strong",
        60..=79 => "passing",
        _ => "retry",
    }
}

} // verus!

fn main() {
    assert_eq!(classify_score(100), "perfect");
    assert_eq!(classify_score(88), "strong");
    assert_eq!(classify_score(65), "passing");
    assert_eq!(classify_score(42), "retry");
}
