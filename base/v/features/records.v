struct Book {
	title string
	pages int
}

fn summarize_book(book Book) string {
	return '${book.title} (${book.pages} pages)'
}

fn main() {
	book := Book{
		title: 'SICP'
		pages: 657
	}
	println(summarize_book(book))
}
