trait Summarizable {
    fn summarize(&self) -> String;
}

struct Score(i32);

impl Summarizable for Score {
    fn summarize(&self) -> String {
        format!("score: {}", self.0)
    }
}

// A second `impl Summarizable for Score` is rejected at compile time (E0119).
fn main() {
    assert_eq!(Score(10).summarize(), "score: 10");
}
