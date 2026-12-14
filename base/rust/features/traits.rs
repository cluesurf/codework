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

fn print_summary<T: Summarizable>(item: &T) {
    println!("{}", item.summary());
}

fn main() {
    print_summary(&Article { title: String::from("Notes") });
}
