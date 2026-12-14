// Groovy 4 native record with immutable named fields and synthesized accessors.
record Book(String title, int pages) {
    String summary() {
        return "${title} (${pages} pages)"
    }
}

def sicp = new Book('SICP', 657)
assert sicp.title() == 'SICP'
assert sicp.pages() == 657
assert sicp.summary() == 'SICP (657 pages)'
println sicp.summary()
