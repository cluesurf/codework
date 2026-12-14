#include <iostream>
#include <string>

struct Book {
    const std::string title;
    const int pages;
};

std::string summarize(const Book& book) {
    return book.title + " (" + std::to_string(book.pages) + " pages)";
}

int main() {
    const Book book{"SICP", 657};
    std::cout << summarize(book) << '\n';
}
