module records;
    typedef struct {
        string title;
        int    pages;
    } book_t;

    const book_t sicp = '{title: "SICP", pages: 657};

    function automatic string summarize_book(book_t book);
        return $sformatf("%s (%0d pages)", book.title, book.pages);
    endfunction

    initial begin
        $display("%s", summarize_book(sicp));
    end
endmodule
