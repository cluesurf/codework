// Record schemas define named fields with static types and dot-notation field access.
#Book: {
	title: string
	pages: int
}

book: #Book & {
	title: "SICP"
	pages: 657
}

summary: "\(book.title) (\(book.pages) pages)" // "SICP (657 pages)"
