#include <stdchecked.h>
#include <stdio.h>

struct Book {
    nt_array_ptr<const char> title;
    int pages;
};

int main(void) {
    const struct Book book = { .title = "SICP", .pages = 657 };
    printf("%s (%d pages)\n", book.title, book.pages);
    return 0;
}
