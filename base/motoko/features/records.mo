import Nat "mo:base/Nat";

type Book = {
  title : Text;
  pages : Nat;
};

func formatBook(book : Book) : Text {
  book.title # " (" # Nat.toText(book.pages) # " pages)"
};

let sicp : Book = { title = "SICP"; pages = 657 };
assert (formatBook(sicp) == "SICP (657 pages)");
