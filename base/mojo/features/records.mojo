@fieldwise_init
struct Book(Copyable, Movable):
    var title: String
    var pages: Int

    fn summary(self) -> String:
        return t"{self.title} ({self.pages} pages)"


fn main():
    var book = Book("SICP", 657)
    print(book.summary())
