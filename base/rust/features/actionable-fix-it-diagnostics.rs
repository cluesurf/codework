// `rustc` emits exact spans plus machine-applicable fixes (apply with `cargo fix`):
//   let count = 1; count += 1;  -> help: consider making this binding mutable: `mut count`
//   total_cout                  -> help: a local variable with a similar name exists: `total_count`
fn main() {
    let mut count = 1;
    count += 1;
    let total_count = count * 10;
    println!("{total_count}");
}
