type Book = shape(
  'title' => string,
  'pages' => int,
);

function formatBook(Book $book): string {
  return "{$book['title']} ({$book['pages']} pages)";
}

<<__EntryPoint>>
function main(): void {
  $book = shape('title' => 'SICP', 'pages' => 657);
  echo formatBook($book) . "\n";
}
