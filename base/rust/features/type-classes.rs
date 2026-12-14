trait Printable {
    fn render(&self) -> String;
}

impl Printable for i32 {
    fn render(&self) -> String { self.to_string() }
}

impl Printable for bool {
    fn render(&self) -> String { self.to_string() }
}

fn format_pair<A: Printable, B: Printable>(first: &A, second: &B) -> String {
    format!("{}, {}", first.render(), second.render())
}

fn main() {
    let formatted = format_pair(&7, &true);
    assert_eq!(formatted, "7, true");
    println!("{formatted}");
}
