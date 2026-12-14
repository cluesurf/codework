include "sys.m";
sys: Sys;

Book: adt {
    title: string;
    pages: int;
};

formatBook(): string {
    book := Book("SICP", 657);
    return sys->sprint("%s (%d pages)", book.title, book.pages);
}
