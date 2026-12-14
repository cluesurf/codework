use fmt;

export type book = struct {
	title: str,
	pages: int,
};

export fn summarize_book(item: const book) str = {
	return fmt::asprintf("{} ({} pages)", item.title, item.pages)!;
};

export fn main() void = {
	const sicp = book { title = "SICP", pages = 657 };
	const summary = summarize_book(sicp);
	defer free(summary);
	assert(summary == "SICP (657 pages)");
	fmt::println(summary)!;
};
