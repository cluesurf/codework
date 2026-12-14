#include <cstdio>
#include <string>

struct Book {
    const char* title;
    int pages;
};

std::string summarizeBook(const Book& book) {
    return std::string{book.title} + " (" + std::to_string(book.pages) + " pages)";
}

int main() {
    const Book book{"SICP", 657};
    std::printf("%s\n", summarizeBook(book).c_str());
}
