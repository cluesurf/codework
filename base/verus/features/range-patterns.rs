use vstd::prelude::*;

verus! {

pub fn grade(score: u32) -> (letter: &'static str)
    requires
        score <= 100,
    ensures
        90 <= score <= 100 ==> letter == "A",
        80 <= score <= 89 ==> letter == "B",
        score <= 79 ==> letter == "C",
{
    match score {
        90..=100 => "A",
        80..=89 => "B",
        0..=79 => "C",
        _ => unreached(),
    }
}

} // verus!

fn main() {
    assert_eq!(grade(95), "A");
    assert_eq!(grade(80), "B");
    assert_eq!(grade(65), "C");
}
