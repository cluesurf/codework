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

fn format_summary<T: Summarizable>(item: &T) -> String {
    item.summary()
}

#[kani::proof]
fn verify_traits() {
    let article = Article { title: "Notes" };
    assert_eq!(format_summary(&article), "Article: Notes");
}
