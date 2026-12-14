#version 460 core

struct Book {
    int titleId;
    int pages;
};

int bookPageCount() {
    Book sicp = Book(1, 657);
    return sicp.pages; // 657
}
