mata:
struct Book {
    string scalar title
    real scalar pages
}

string scalar book_summary(struct Book scalar b)
{
    return(sprintf("%s (%g pages)", b.title, b.pages))
}

struct Book scalar sicp
sicp.title = "SICP"
sicp.pages = 657
book_summary(sicp)
end
