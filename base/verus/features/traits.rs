use vstd::prelude::*;

verus! {

pub trait HasTitle {
    fn title(&self) -> &'static str;
}

pub struct Article {
    pub title: &'static str,
}

impl HasTitle for Article {
    fn title(&self) -> &'static str {
        self.title
    }
}

} // verus!

pub trait Summarizable {
    fn summary(&self) -> String;
}

impl Summarizable for Article {
    fn summary(&self) -> String {
        format!("Article: {}", self.title())
    }
}

pub fn print_summary<T: Summarizable>(item: &T) -> String {
    item.summary()
}

fn main() {
    let article = Article { title: "Notes" };
    assert_eq!(print_summary(&article), "Article: Notes");
}
