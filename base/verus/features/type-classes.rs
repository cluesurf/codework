use vstd::prelude::*;

verus! {

pub trait TagSpec {
    spec fn tag_code(&self) -> int;
}

impl TagSpec for i32 {
    open spec fn tag_code(&self) -> int {
        *self as int
    }
}

impl TagSpec for bool {
    open spec fn tag_code(&self) -> int {
        if *self { 1 } else { 0 }
    }
}

} // verus!

pub trait Printable {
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

pub fn format_pair<A: Printable, B: Printable>(first: A, second: B) -> String {
    format!("{}, {}", first.render(), second.render())
}

fn main() {
    assert_eq!(format_pair(7, true), "7, true");
}
