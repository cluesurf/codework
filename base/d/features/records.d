import std.format : format;
import std.stdio : writeln;

struct Book {
    immutable string title;
    immutable int pages;
}

string summary(Book book) {
    return format("%s (%d pages)", book.title, book.pages);
}

void main() {
    auto book = Book("SICP", 657);
    writeln(summary(book));
}
