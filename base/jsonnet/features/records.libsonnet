local makeBook(title, pages) = {
  title: title,
  pages: pages,
};

local formatBook(book) =
  '%s (%d pages)' % [book.title, book.pages];

local sicp = makeBook('SICP', 657);

{
  book: sicp,
  summary: formatBook(sicp),   // "SICP (657 pages)"
}
