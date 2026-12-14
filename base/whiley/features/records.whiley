type string is int[]
type Book is {string title, int pages}

function describePages(Book b) -> (int):
    return b.pages

public export method test():
    Book sicp = {title: "SICP", pages: 657}
    assume sicp.title == "SICP"
    assume describePages(sicp) == 657
