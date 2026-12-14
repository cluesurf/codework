trait Summarizable<T> {
    fn summary(self: @T) -> ByteArray;
}

#[derive(Drop)]
struct Article {
    title: ByteArray,
}

impl ArticleSummarizable of Summarizable<Article> {
    fn summary(self: @Article) -> ByteArray {
        let title = self.title.clone();
        format!("Article: {title}")
    }
}

fn format_summary<T, +Summarizable<T>, +Drop<T>>(item: T) -> ByteArray {
    item.summary()
}

fn main() {
    let article = Article { title: "Notes" };
    assert_eq!(format_summary(article), "Article: Notes");
}
