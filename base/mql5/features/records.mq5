struct Book {
   string title;
   int pages;
};

string FormatBook(const Book &book) {
   return book.title + " (" + IntegerToString(book.pages) + " pages)";
}

void OnStart() {
   const Book sicp = {"SICP", 657};
   Print(FormatBook(sicp));
}
