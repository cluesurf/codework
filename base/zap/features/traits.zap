pub protocol Summarizable {
  fn summary(self) -> String
}

pub struct Article {
  title :: String
}

impl Summarizable, for: Article {
  pub fn summary(self :: Article) -> String {
    "Article: #{self.title}"
  }
}

pub struct Printer {
  pub fn show(item :: Summarizable) -> String {
    Summarizable.summary(item)
  }
}
