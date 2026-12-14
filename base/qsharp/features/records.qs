namespace Example {
    struct Book {
        Title : String,
        Pages : Int,
    }

    function FormatBook(book : Book) : String {
        return $"{book.Title} ({book.Pages} pages)";
    }

    @EntryPoint()
    function Main() : String {
        let sicp = new Book { Title = "SICP", Pages = 657 };
        return FormatBook(sicp);
    }
}
