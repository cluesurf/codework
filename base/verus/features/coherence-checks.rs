use vstd::prelude::*;

verus! {

pub struct Score(pub i32);

pub trait ScoreValue {
    spec fn value_spec(&self) -> int;

    fn value(&self) -> (v: i32)
        ensures
            v as int == self.value_spec();
}

impl ScoreValue for Score {
    open spec fn value_spec(&self) -> int {
        self.0 as int
    }

    fn value(&self) -> (v: i32) {
        self.0
    }
}

} // verus!

pub trait Summarizable {
    fn summarize(&self) -> String;
}

impl Summarizable for Score {
    fn summarize(&self) -> String {
        format!("score: {}", self.value())
    }
}

// Declaring a second `impl Summarizable for Score` fails with E0119 (conflicting implementations).
fn main() {
    assert_eq!(Score(10).summarize(), "score: 10");
}
