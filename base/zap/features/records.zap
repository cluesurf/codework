pub struct Book {
  title :: String
  pages :: i64

  pub fn summary(self :: Book) -> String {
    "#{self.title} (#{self.pages} pages)"
  }

  pub fn main(_args :: [String]) -> u8 {
    book = %Book{title: "SICP", pages: 657}
    Book.summary(book) |> IO.puts()
    0
  }
}
