[indent=4]

struct Book
    title : string
    pages : int

    construct (title : string, pages : int)
        this.title = title
        this.pages = pages

    def summary () : string
        return "%s (%d pages)".printf (title, pages)

init
    var book = Book ("SICP", 657)
    print ("%s", book.summary ())
