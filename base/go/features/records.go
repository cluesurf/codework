package main

import "fmt"

type Book struct {
	Title string
	Pages int
}

func summarize(book Book) string {
	return fmt.Sprintf("%s (%d pages)", book.Title, book.Pages)
}

func main() {
	book := Book{Title: "SICP", Pages: 657}
	fmt.Println(summarize(book))
}
