#import "Basic";

Book :: struct {
    title: string;
    pages: int;
}

summarize :: (book: Book) -> string {
    return tprint("% (% pages)", book.title, book.pages);
}

main :: () {
    book :: Book.{ title = "SICP", pages = 657 };
    print("%\n", summarize(book));
}
