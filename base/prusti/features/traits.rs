trait Summarizable {
    fn summary(&self) -> String;
}

struct Article {
    title: &'static str,
}

impl Summarizable for Article {
    fn summary(&self) -> String {
        format!("Article: {}", self.title)
    }
}

fn render_summary<T: Summarizable>(item: &T) -> String {
    item.summary()
}

fn main() {
    let article = Article { title: "Notes" };
    assert_eq!(render_summary(&article), "Article: Notes");
}
