#include <stddef.h>
#include <stdio.h>

typedef struct {
    const char *const title;
    const int pages;
} Book;

static void formatBook(const Book *book, char *buffer, size_t capacity) {
    snprintf(buffer, capacity, "%s (%d pages)", book->title, book->pages);
}

int main(void) {
    const Book book = {.title = "SICP", .pages = 657};
    char summary[64];
    formatBook(&book, summary, sizeof(summary));
    puts(summary);
    return 0;
}
