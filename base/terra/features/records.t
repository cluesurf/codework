local C = terralib.includec("stdio.h")

struct Book {
    title : rawstring
    pages : int
}

terra formatBook(buf : rawstring)
    var b = Book { "SICP", 657 }
    C.sprintf(buf, "%s (%d pages)", b.title, b.pages)
end
