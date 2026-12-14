trait Printable {
    fn render(&self) -> String;
}

impl Printable for i32 {
    fn render(&self) -> String {
        self.to_string()
    }
}

impl Printable for bool {
    fn render(&self) -> String {
        self.to_string()
    }
}

fn format_pair<A: Printable, B: Printable>(left: A, right: B) -> String {
    format!("{}, {}", left.render(), right.render())
}

#[kani::proof]
fn verify_type_classes() {
    assert_eq!(format_pair(7, true), "7, true");
}
