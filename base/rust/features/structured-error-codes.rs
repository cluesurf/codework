// Every compiler error carries a stable code explainable with `rustc --explain E0308`.
// For example, `let count: i32 = "abc";` produces error[E0308]: mismatched types.
fn main() {
    let count: i32 = 42;
    println!("{count}");
}
