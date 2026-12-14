class Book {
    has Str:D $.title is required;
    has Int:D $.pages is required;

    method summary(--> Str) {
        "$.title ($.pages pages)"
    }
}

my $book = Book.new(title => 'SICP', pages => 657);
say $book.summary;
