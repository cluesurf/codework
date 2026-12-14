/* Immutable-style struct record with named fields title and pages */
struct Book {
    string title;
    int pages;
};

struct Book book;

BEGIN
{
    book.title = "SICP";
    book.pages = 657;
    printf("%s (%d pages)\n", book.title, book.pages);
    exit(0);
}
