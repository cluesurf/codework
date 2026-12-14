module records_demo;

import std::io;
import std::core::string;

struct Book
{
	String title;
	int pages;
}

fn String Book.summary(&self)
{
	return string::tformat("%s (%d pages)", self.title, self.pages);
}

fn void main()
{
	@pool()
	{
		Book book = { .title = "SICP", .pages = 657 };
		io::printn(book.summary());
	};
}
