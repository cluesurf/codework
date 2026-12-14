trait Summarizable {
    fn summarize(&self) -> String;
}

struct Score(u32);

impl Summarizable for Score {
    fn summarize(&self) -> String {
        format!("score: {}", self.0)
    }
}
// Adding a second `impl Summarizable for Score` is rejected at compile time (E0119).

fn main() {
    println!("{}", Score(10).summarize());
}
