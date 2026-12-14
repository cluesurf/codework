use vstd::prelude::*;

verus! {

pub fn final_score() -> (score: i32)
    ensures
        score == 40,
{
    let mut score: i32 = 10;
    score = score + 15;
    assert(score == 25);
    score = 40;
    score
}

} // verus!

fn main() {
    assert_eq!(final_score(), 40);
}
