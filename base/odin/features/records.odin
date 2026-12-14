package main

import "core:fmt"

Book :: struct {
	title: string,
	pages: int,
}

format_book :: proc(book: Book) -> string {
	return fmt.tprintf("%s (%d pages)", book.title, book.pages)
}

main :: proc() {
	book := Book{title = "SICP", pages = 657}
	fmt.println(format_book(book))
}
