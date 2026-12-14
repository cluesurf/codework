import ballerina/io;

type Book readonly & record {|
    string title;
    int pages;
|};

function formatBook(Book book) returns string {
    return string `${book.title} (${book.pages} pages)`;
}

public function main() {
    Book sicp = {title: "SICP", pages: 657};
    io:println(formatBook(sicp));
}
