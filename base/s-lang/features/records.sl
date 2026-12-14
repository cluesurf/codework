% User-defined structs provide named record fields
typedef struct { title, pages } Book_Type;

define format_book(book)
{
   return sprintf("%s (%d pages)", book.title, book.pages);
}

variable book = @Book_Type;
book.title = "SICP";
book.pages = 657;
vmessage("%s", format_book(book));
