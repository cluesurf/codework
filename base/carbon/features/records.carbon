library "records";
import Cpp library "<string>";

class Book {
  var title: Cpp.std.string;
  var pages: i32;
}

fn FormatBook(book: Book) -> Cpp.std.string {
  return book.title + " (" + Cpp.std.to_string(book.pages) + " pages)";
}

fn VerifyRecord() -> Cpp.std.string {
  let book: Book = {.title = Cpp.std.string("SICP"), .pages = 657};
  return FormatBook(book);
}
