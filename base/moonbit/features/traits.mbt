trait Summarizable {
  summary(Self) -> String
}

struct Article {
  title : String
}

impl Summarizable for Article with summary(self) {
  "Article: " + self.title
}

fn[T : Summarizable] print_summary(item : T) -> String {
  item.summary()
}

fn main {
  println(print_summary(Article::{ title: "Notes" }))
}
