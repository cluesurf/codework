typedef struct {
    __constant char *title;
    int pages;
} Book;

__kernel void records_demo(void) {
    if (get_global_id(0) == 0) {
        const Book book = {"SICP", 657};
        printf("%s (%d pages)\n", book.title, book.pages);
    }
}
