class Book
{
  U8 *title;
  I64 pages;
};

Book book;
book.title = "SICP";
book.pages = 657;
"%s (%d pages)\n", book.title, book.pages;
