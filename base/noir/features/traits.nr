trait Summarizable {
    fn summary(self) -> [u8];
}

struct Article {
    title: str<5>,
}

impl Summarizable for Article {
    fn summary(self) -> [u8] {
        let mut output = "Article: ".as_bytes().as_slice();
        for byte in self.title.as_bytes() {
            output = output.push_back(byte);
        }
        output
    }
}

fn print_summary<T>(item: T) -> [u8] where T: Summarizable {
    item.summary()
}

#[test]
fn test_traits() {
    let article = Article { title: "Notes" };
    assert_eq(print_summary(article), "Article: Notes".as_bytes().as_slice());
}
