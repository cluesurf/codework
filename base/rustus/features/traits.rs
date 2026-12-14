trait Summarizable {
    fn summary(&self) -> String;
}

struct Article {
    title: String,
}

impl Summarizable for Article {
    fn summary(&self) -> String {
        format!("Article: {}", self.title)
    }
}

fn describe<T: Summarizable>(item: &T) -> String {
    item.summary()
}

fn main() {
    let post = Article { title: String::from("Plutus V3") };
    assert_eq!(describe(&post), "Article: Plutus V3");
}
